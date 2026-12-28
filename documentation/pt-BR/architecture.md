# Arquitetura — Breakout DOS Edition

## Visão Geral

O código é organizado em quatro camadas desacopladas em Object Pascal (`{$mode objfpc}{$H+}`), sem dependências externas:

| Camada | Caminho | Responsabilidade |
| :--- | :--- | :--- |
| **Core** | `src/Core/` | Tipos e constantes (`GameTypes`), barramento de eventos (`GameEvents`, `GameEventBus`), estado do mundo (`GameWorld`) e loop principal a 60 FPS (`GameEngine`). |
| **Domain** | `src/Domain/` | Entidades (`Paddle`, `Ball`, `Brick`, `PowerUp`, `LaserBolt`, `Particle`, `FloatingText`), mapas ASCII (`LevelFactory`) e colisão/reflexão (`PhysicsEngine`). |
| **Infrastructure** | `src/Infrastructure/Console/` | Entrada não bloqueante e sequências ANSI (`ConsoleAdapter`), buffer duplo virtual por diferença (`ScreenBuffer`). |
| **Presentation** | `src/Presentation/` | Painel lateral e persistência de recorde (`GameHUD`), State Pattern (`IGameState`, `BaseGameState` e 6 estados concretos). |

## Padrões de Projeto

- **Facade / Game Loop (`TGameEngine`):** inicializa console, mundo e estados; limita `dt` a `MAX_DELTA_TIME = 0.05`; mantém alvo de `TARGET_FPS = 60`; restaura o terminal em `try ... finally`.
- **State Pattern (`IGameState`):** isola `Title`, `Playing`, `Paused`, `LevelClear`, `GameOver` e `Victory`.
- **Observer Pattern (`GameEventBus`):** desacopla eventos de jogo (impacto, destruição, combo, power-up, perda de vida, etc.) das reações visuais/sonoras.
- **Factory Method (`TLevelFactory`):** constrói as 5 fases ASCII (grade `11×9`) com bônus progressivo de velocidade da bola.
- **Double Buffering (`TScreenBuffer`):** compara células virtuais (`TScreenCell`) para enviar apenas o que mudou ao terminal ANSI.

## Constantes Principais (`src/Core/GameTypes.pas`)

- Tela: `80×24` (`FIELD_WIDTH = 56`, `FIELD_HEIGHT = 22`, `SIDEBAR_WIDTH = 19`)
- Grade de blocos: `11×9` (`BRICK_WIDTH = 5`, `BRICK_HEIGHT = 1`)
- Vidas: `INITIAL_LIVES = 3`, `MAX_LIVES = 5`
- Velocidades: `BALL_BASE_SPEED = 16.5`, `BALL_MIN_SPEED = 11.0`, `BALL_MAX_SPEED = 31.0`, `PADDLE_SPEED = 52.0`
- Temporizadores: `POWERUP_DURATION = 10.0` s, `LASER_COOLDOWN = 0.28` s
- Arquivo de recorde: `HIGHSCORE_FILE = 'breakout_hiscore.dat'`

## Fluxo da Máquina de Estados

```mermaid
stateDiagram-v2
    [*] --> Title
    Title --> Playing: Iniciar (Enter/Espaço)
    Playing --> Paused: P
    Paused --> Playing: P
    Playing --> LevelClear: Todos os blocos destrutíveis removidos
    LevelClear --> Playing: Próxima fase
    LevelClear --> Victory: Última fase concluída
    Playing --> GameOver: Vidas == 0
    GameOver --> Playing: Reiniciar (R/Enter)
    Victory --> Playing: Reiniciar (R/Enter)
```
