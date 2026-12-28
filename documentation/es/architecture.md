# Arquitectura — Breakout DOS Edition

## Visión General

El código está organizado en cuatro capas desacopladas en Object Pascal (`{$mode objfpc}{$H+}`), sin dependencias externas:

| Capa | Ruta | Responsabilidad |
| :--- | :--- | :--- |
| **Core** | `src/Core/` | Tipos y constantes (`GameTypes`), bus de eventos (`GameEvents`, `GameEventBus`), estado del mundo (`GameWorld`) y bucle principal a 60 FPS (`GameEngine`). |
| **Domain** | `src/Domain/` | Entidades (`Paddle`, `Ball`, `Brick`, `PowerUp`, `LaserBolt`, `Particle`, `FloatingText`), mapas ASCII (`LevelFactory`) y colisión/rebote (`PhysicsEngine`). |
| **Infrastructure** | `src/Infrastructure/Console/` | Entrada no bloqueante y secuencias ANSI (`ConsoleAdapter`), doble búfer virtual por diferencia (`ScreenBuffer`). |
| **Presentation** | `src/Presentation/` | Panel lateral y persistencia de récord (`GameHUD`), patrón State (`IGameState`, `BaseGameState` y 6 estados concretos). |

## Patrones de Diseño

- **Facade / Game Loop (`TGameEngine`):** inicializa consola, mundo y estados; limita `dt` a `MAX_DELTA_TIME = 0.05`; mantiene `TARGET_FPS = 60`; restaura la terminal en `try ... finally`.
- **State Pattern (`IGameState`):** aísla `Title`, `Playing`, `Paused`, `LevelClear`, `GameOver` y `Victory`.
- **Observer Pattern (`GameEventBus`):** desacopla eventos del juego (golpe, destrucción, combo, potenciador, pérdida de vida, etc.) de las reacciones visuales/sonoras.
- **Factory Method (`TLevelFactory`):** construye los 5 niveles ASCII (cuadrícula `11×9`) con bonificación progresiva de velocidad.
- **Double Buffering (`TScreenBuffer`):** compara celdas virtuales (`TScreenCell`) para enviar únicamente los cambios a la terminal ANSI.

## Constantes Principales (`src/Core/GameTypes.pas`)

- Pantalla: `80×24` (`FIELD_WIDTH = 56`, `FIELD_HEIGHT = 22`, `SIDEBAR_WIDTH = 19`)
- Cuadrícula de bloques: `11×9` (`BRICK_WIDTH = 5`, `BRICK_HEIGHT = 1`)
- Vidas: `INITIAL_LIVES = 3`, `MAX_LIVES = 5`
- Velocidades: `BALL_BASE_SPEED = 16.5`, `BALL_MIN_SPEED = 11.0`, `BALL_MAX_SPEED = 31.0`, `PADDLE_SPEED = 52.0`
- Temporizadores: `POWERUP_DURATION = 10.0` s, `LASER_COOLDOWN = 0.28` s
- Archivo de récord: `HIGHSCORE_FILE = 'breakout_hiscore.dat'`

## Flujo de la Máquina de Estados

```mermaid
stateDiagram-v2
    [*] --> Title
    Title --> Playing: Iniciar (Enter/Espacio)
    Playing --> Paused: P
    Paused --> Playing: P
    Playing --> LevelClear: Todos los bloques destructibles eliminados
    LevelClear --> Playing: Siguiente nivel
    LevelClear --> Victory: Último nivel completado
    Playing --> GameOver: Vidas == 0
    GameOver --> Playing: Reiniciar (R/Enter)
    Victory --> Playing: Reiniciar (R/Enter)
```
