<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/English-EN-0052CC?style=plastic" alt="English" /></a>
  <a href="README.pt-BR.md"><img src="https://img.shields.io/badge/Portugu%C3%AAs-Brasil-009C3B?style=plastic" alt="Português (Brasil)" /></a>
  <img src="https://img.shields.io/badge/Idioma-Espa%C3%B1ol%20(Actual)-AA151B?style=plastic" alt="Español" />
</p>

<h1 align="center">Breakout DOS Edition</h1>

<p align="center">
  <strong>Un juego Breakout retro para terminal ANSI construido en Object Pascal / Free Pascal.</strong><br />
  Estética clásica DOS 80×24, renderizado de 16 colores con doble búfer, bucle a 60 FPS, 5 niveles y 7 potenciadores.
</p>

<!-- Línea 1: Release, Actividad, Comunidad y Licencia (style=plastic) -->
<p align="center">
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/releases">
    <img src="https://img.shields.io/github/v/release/bomrafinha/terminal-breakout-ansi?style=plastic&color=brightgreen" alt="Release" />
  </a>
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/commits/master">
    <img src="https://img.shields.io/github/last-commit/bomrafinha/terminal-breakout-ansi?style=plastic&color=blue" alt="Último Commit" />
  </a>
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/stargazers">
    <img src="https://img.shields.io/github/stars/bomrafinha/terminal-breakout-ansi?style=plastic&color=yellow" alt="Stars" />
  </a>
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/issues">
    <img src="https://img.shields.io/github/issues/bomrafinha/terminal-breakout-ansi?style=plastic&color=orange" alt="Issues" />
  </a>
  <a href="./LICENSE">
    <img src="https://img.shields.io/github/license/bomrafinha/terminal-breakout-ansi?style=plastic&color=lightgrey" alt="Licencia" />
  </a>
</p>

<!-- Línea 2: Stack y Plataformas (style=plastic) -->
<p align="center">
  <img src="https://img.shields.io/badge/Object%20Pascal-B22222?style=plastic&logo=delphi&logoColor=white" alt="Object Pascal" />
  <img src="https://img.shields.io/badge/Lazarus-000000?style=plastic&logo=lazarus&logoColor=white" alt="Lazarus" />
  <img src="https://img.shields.io/badge/Dependencies-None-brightgreen?style=plastic" alt="Sin Dependencias" />
  <img src="https://img.shields.io/badge/Linux-FCC624?style=plastic&logo=linux&logoColor=black" alt="Linux" />
  <img src="https://img.shields.io/badge/Windows-0078D6?style=plastic" alt="Windows" />
</p>

<p align="center">
  <a href="#-inicio-rápido">Inicio Rápido</a> ·
  <a href="#-demostración-y-capturas">Demo</a> ·
  <a href="#-uso-y-ejemplos">Controles</a> ·
  <a href="#-arquitectura">Arquitectura</a> ·
  <a href="#-documentación">Documentación</a> ·
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/issues">Reportar Error</a>
</p>

---

<p align="center">
  <img src="documentation/images/demo.gif" alt="Demostración de Breakout DOS Edition" width="760" />
</p>

---

## 📌 Tabla de Contenidos

- [Acerca del Proyecto](#-acerca-del-proyecto)
- [Características Principales](#-características-principales)
- [Demostración y Capturas](#-demostración-y-capturas)
- [Arquitectura](#-arquitectura)
- [Inicio Rápido](#-inicio-rápido)
- [Uso y Ejemplos](#-uso-y-ejemplos)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [Documentación](#-documentación)
- [Soporte para Agentes de IA e IDEs](#-soporte-para-agentes-de-ia-e-ides)
- [Hoja de Ruta](#-hoja-de-ruta)
- [Cómo Contribuir](#-cómo-contribuir)
- [Autoría y Créditos](#-autoría-y-créditos)
- [Licencia](#-licencia)

---

## 🎯 Acerca del Proyecto

**Breakout DOS Edition** (`terminal-breakout-ansi`) lleva la experiencia clásica de romper bloques directamente a la terminal usando **Object Pascal / Free Pascal** puro y secuencias de escape ANSI.

Combina la estética nostálgica **CGA/EGA/VGA de 16 colores (80×24)** con arquitectura limpia: capas desacopladas, patrón State, bus de eventos Observer, niveles mediante Factory Method y renderizado por doble búfer en consola.

---

## ✨ Características Principales

- **Motor ANSI 80×24 Clásico:** paleta DOS de 16 colores con bordes UTF-8 y doble búfer incremental (`ScreenBuffer`).
- **5 Niveles:** `RAINBOW WALL`, `PYRAMID FORT`, `SPACE INVADER`, `DIAMOND CORE` y `DOS FORTRESS`, con velocidad progresiva.
- **5 Tipos de Bloque:** Soft (1 HP), Medium (2 HP), Hard (3 HP), Gold indestructible (`G`) y Explosive TNT (`X` — explosión 3×3).
- **7 Potenciadores:** Expand (`E`), Shrink (`S`), MultiBall (`M`), Slow (`W`), Laser (`L`), FireBall (`F`) y Extra Life (`+`).
- **Pulido Visual y Persistencia:** partículas, textos flotantes, combos, sonido opcional y récord local guardado en `breakout_hiscore.dat`.
- **Cero Dependencias Externas:** solo RTL de Free Pascal y `Generics.Collections`.

---

## 🎬 Demostración y Capturas

<p align="center">
  <img src="documentation/images/demo.gif" alt="Breakout DOS Edition ejecutándose en una terminal ANSI 80x24" width="760" /><br />
  <em>Grabado directamente desde una terminal ANSI 80×24 usando VHS.</em>
</p>

---

## 🧠 Arquitectura

```mermaid
flowchart LR
    Input["Entrada de Terminal (ConsoleAdapter)"] --> Engine["GameEngine (Bucle 60 FPS)"]
    Engine --> State["IGameState Activo (Title / Playing / Paused / ...)"]
    State --> Physics["PhysicsEngine y LevelFactory"]
    Physics --> World["GameWorld y Entidades"]
    World --> Bus["GameEventBus (Observer)"]
    State --> Buffer["ScreenBuffer (Doble Búfer ANSI)"]
    Buffer --> Terminal["Terminal ANSI (80x24)"]
```

---

## 🚀 Inicio Rápido

> [!TIP]
> ¿Solo quieres jugar? Descarga el binario listo para **Linux** o **Windows** en [Releases](https://github.com/bomrafinha/terminal-breakout-ansi/releases).

### Prerrequisitos

- **Compilador Free Pascal** (`fpc >= 3.2.2`) y/o **Lazarus** (`lazbuild`)
- **Terminal UTF-8 compatible con ANSI** (mínimo **80×24** columnas/líneas)

### Instalación y Ejecución

```bash
# 1. Clona el repositorio
git clone https://github.com/bomrafinha/terminal-breakout-ansi.git
cd terminal-breakout-ansi

# 2. Compila con Lazarus (recomendado)
lazbuild BreakoutDOS.lpi

# 3. Ejecuta en una terminal interactiva
./BreakoutDOS
```

> [!TIP]
> También puedes compilar directamente con `fpc` sin Lazarus. Consulta [documentation/es/setup_guide.md](documentation/es/setup_guide.md) para ver el comando exacto y notas para Windows.

---

## 💡 Uso y Ejemplos

### Controles del Teclado

| Tecla(s) | Acción |
| :--- | :--- |
| `←` / `A` / `H` | Mover la paleta a la izquierda |
| `→` / `D` / `L` | Mover la paleta a la derecha |
| `Espacio` | Lanzar bola / disparar láseres dobles (con potenciador Laser activo) |
| `Enter` | Confirmar menú / iniciar partida |
| `P` | Pausar / reanudar |
| `R` | Reiniciar partida actual |
| `S` | Alternar sonido |
| `Q` / `Esc` | Salir |

<details>
<summary><b>Leyenda de Bloques y Potenciadores</b></summary>

| Símbolo | Tipo de Bloque | Comportamiento |
| :---: | :--- | :--- |
| `1` | Soft | Bloque de color común (1 HP) |
| `2` | Medium | Bloque reforzado (2 HP) |
| `3` | Hard | Bloque blindado (3 HP) |
| `G` | Gold | Bloque indestructible |
| `X` | Explosive | Bloque TNT — destruye vecinos en radio 3×3 |

| Potenciador | Efecto |
| :--- | :--- |
| `[E]` Expand | Ensancha la paleta |
| `[S]` Shrink | Reduce la paleta (peligro) |
| `[M]` MultiBall | Genera bolas adicionales |
| `[W]` Slow | Reduce la velocidad de la bola |
| `[L]` Laser | Habilita disparos dobles de láser (`Espacio`) |
| `[F]` FireBall | La bola atraviesa bloques destructibles |
| `[+]` Extra Life | Otorga una vida extra (hasta `MAX_LIVES = 5`) |

</details>

---

## 📁 Estructura del Proyecto

```text
terminal-breakout-ansi/
├── BreakoutDOS.lpr                # Punto de entrada
├── BreakoutDOS.lpi                # Configuración del proyecto Lazarus
├── src/
│   ├── Core/                      # GameTypes, GameEvents, GameEventBus, GameWorld, GameEngine
│   ├── Domain/
│   │   ├── Entities/              # Paddle, Ball, Brick, PowerUp, LaserBolt, Particle, FloatingText
│   │   ├── Levels/                # LevelFactory (5 mapas ASCII)
│   │   └── Physics/               # PhysicsEngine (colisión y rebote)
│   ├── Infrastructure/
│   │   └── Console/               # ConsoleAdapter (ANSI/entrada), ScreenBuffer (doble búfer)
│   └── Presentation/
│       ├── HUD/                   # GameHUD (panel lateral y récord)
│       └── States/                # IGameState y 6 estados concretos
├── documentation/                 # Documentación estandarizada (en, pt-BR, es, imágenes)
├── LICENSE                        # Licencia MIT
├── README.md                      # Documentación en inglés (principal)
├── README.pt-BR.md                # Documentación en portugués (Brasil)
└── README.es.md                   # Documentación en español
```

---

## 📚 Documentación

- [`documentation/es/setup_guide.md`](documentation/es/setup_guide.md) — Instrucciones de compilación (`lazbuild` y `fpc`) y requisitos de terminal.
- [`documentation/es/architecture.md`](documentation/es/architecture.md) — Diseño en capas, patrón State, bus de eventos y constantes.
- [Issues cerrados (#1–#13)](https://github.com/bomrafinha/terminal-breakout-ansi/issues?q=is%3Aissue+is%3Aclosed) — Correcciones y mejoras archivadas de las rondas 01–06.

---

## 🤖 Soporte para Agentes de IA e IDEs

- [`AGENTS.md`](AGENTS.md) — Instrucciones universales para agentes de IA.
- [`GEMINI.md`](GEMINI.md) — Resumen ejecutivo para Google Antigravity.
- [`.github/copilot-instructions.md`](.github/copilot-instructions.md) — Contexto para GitHub Copilot & VS Code.

---

## 🗺️ Hoja de Ruta

- [x] Bucle principal a 60 FPS y renderizador ANSI con doble búfer
- [x] 5 niveles jugables, 5 tipos de bloques y 7 potenciadores
- [x] Persistencia local de récord (`breakout_hiscore.dat`)
- [x] Documentación multilingüe (EN / PT-BR / ES) y archivos de apoyo de IA
- [x] GIF de juego grabado en terminal en `documentation/images/demo.gif`
- [x] Pruebas unitarias automatizadas (`tests/BreakoutTests.lpr`) y CI + Releases Linux/Windows
- [x] Esquema de versionado: `<añosDelProyecto>.<mesDelRelease>.<númeroDelRelease>` (ej.: `v1.12.1`)

Consulta los [issues abiertos](https://github.com/bomrafinha/terminal-breakout-ansi/issues) para ver la lista completa de mejoras propuestas y problemas conocidos.

---

## 🤝 Cómo Contribuir

¡Las contribuciones son bienvenidas!

1. Haz un fork del repositorio.
2. Crea una rama para tu cambio (`git checkout -b feature/mi-funcion`).
3. Haz commit de tus cambios (`git commit -m "feat: agrega mi función"`).
4. Sube los cambios (`git push origin feature/mi-funcion`).
5. Abre un Pull Request.

> [!NOTE]
> Usa etiquetas en los issues (`bug`, `enhancement`, `feature`, `documentation`) y referencia los issues resueltos en los commits (ej.: `Fixes #12`).

---

## 👤 Autoría y Créditos

Desarrollado por **Rafael Rossa (`@bomrafinha`)**.

<p align="center">
  <a href="https://github.com/bomrafinha"><img src="https://img.shields.io/badge/GitHub-%23121011?style=plastic&logo=github&logoColor=white" alt="GitHub" /></a>
  <a href="https://www.linkedin.com/in/bomrafinha/"><img src="https://img.shields.io/badge/LinkedIn-%230077B5?style=plastic" alt="LinkedIn" /></a>
  <a href="https://www.youtube.com/bomrafinha"><img src="https://img.shields.io/badge/YouTube-%23FF0000?style=plastic&logo=youtube&logoColor=white" alt="YouTube" /></a>
  <a href="https://www.bomrafinha.dev"><img src="https://img.shields.io/badge/Blog-%23000000?style=plastic&logo=blogger&logoColor=white" alt="Blog" /></a>
</p>

---

## 📄 Licencia

Distribuido bajo la licencia MIT. Consulta [`LICENSE`](./LICENSE) para más detalles.
