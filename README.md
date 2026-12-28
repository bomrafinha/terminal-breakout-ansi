<p align="center">
  <img src="https://img.shields.io/badge/Language-English%20(Current)-0052CC?style=plastic" alt="English" />
  <a href="README.pt-BR.md"><img src="https://img.shields.io/badge/Portugu%C3%AAs-Brasil-009C3B?style=plastic" alt="Português (Brasil)" /></a>
  <a href="README.es.md"><img src="https://img.shields.io/badge/Espa%C3%B1ol-ES-AA151B?style=plastic" alt="Español" /></a>
</p>

<h1 align="center">Breakout DOS Edition</h1>

<p align="center">
  <strong>A retro ANSI terminal Breakout game built in Object Pascal / Free Pascal.</strong><br />
  Classic 80×24 DOS aesthetics, 16-color double-buffered rendering, 60 FPS game loop, 5 levels, and 7 power-ups.
</p>

<!-- Row 1: Release, Activity, Community & License (style=plastic) -->
<p align="center">
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/releases">
    <img src="https://img.shields.io/github/v/release/bomrafinha/terminal-breakout-ansi?style=plastic&color=brightgreen" alt="Release" />
  </a>
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/commits/master">
    <img src="https://img.shields.io/github/last-commit/bomrafinha/terminal-breakout-ansi?style=plastic&color=blue" alt="Last Commit" />
  </a>
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/stargazers">
    <img src="https://img.shields.io/github/stars/bomrafinha/terminal-breakout-ansi?style=plastic&color=yellow" alt="Stars" />
  </a>
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/issues">
    <img src="https://img.shields.io/github/issues/bomrafinha/terminal-breakout-ansi?style=plastic&color=orange" alt="Issues" />
  </a>
  <a href="./LICENSE">
    <img src="https://img.shields.io/github/license/bomrafinha/terminal-breakout-ansi?style=plastic&color=lightgrey" alt="License" />
  </a>
</p>

<!-- Row 2: Tech Stack & Supported Platforms (style=plastic) -->
<p align="center">
  <img src="https://img.shields.io/badge/Object%20Pascal-B22222?style=plastic&logo=delphi&logoColor=white" alt="Object Pascal" />
  <img src="https://img.shields.io/badge/Lazarus-000000?style=plastic&logo=lazarus&logoColor=white" alt="Lazarus" />
  <img src="https://img.shields.io/badge/Dependencies-None-brightgreen?style=plastic" alt="Zero Dependencies" />
  <img src="https://img.shields.io/badge/Linux-FCC624?style=plastic&logo=linux&logoColor=black" alt="Linux" />
  <img src="https://img.shields.io/badge/Windows-0078D6?style=plastic" alt="Windows" />
</p>

<p align="center">
  <a href="#-quick-start">Quick Start</a> ·
  <a href="#-demo--screenshots">Demo</a> ·
  <a href="#-usage--examples">Controls</a> ·
  <a href="#-architecture">Architecture</a> ·
  <a href="#-documentation">Documentation</a> ·
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/issues">Report Bug</a>
</p>

---

<p align="center">
  <img src="documentation/images/demo.gif" alt="Breakout DOS Edition Gameplay Demo" width="760" />
</p>

---

## 📌 Table of Contents

- [About](#-about)
- [Key Features](#-key-features)
- [Demo & Screenshots](#-demo--screenshots)
- [Architecture](#-architecture)
- [Quick Start](#-quick-start)
- [Usage & Examples](#-usage--examples)
- [Project Structure](#-project-structure)
- [Documentation](#-documentation)
- [AI Agent & IDE Support](#-ai-agent--ide-support)
- [Roadmap](#-roadmap)
- [Contributing](#-contributing)
- [Author & Credits](#-author--credits)
- [License](#-license)

---

## 🎯 About

**Breakout DOS Edition** (`terminal-breakout-ansi`) brings the classic arcade brick-breaker experience straight to the terminal using pure **Object Pascal / Free Pascal** and ANSI escape sequences.

It combines nostalgic **80×24 16-color CGA/EGA/VGA** visuals with clean software architecture: layered modules, State Pattern, Observer Event Bus, Factory Method levels, and diff-based double-buffered console rendering.

---

## ✨ Key Features

- **Classic 80×24 ANSI Engine:** 16-color DOS palette with UTF-8 box-drawing glyphs and diff-based double buffering (`ScreenBuffer`).
- **5 Handcrafted Levels:** `RAINBOW WALL`, `PYRAMID FORT`, `SPACE INVADER`, `DIAMOND CORE`, and `DOS FORTRESS`, with progressive ball speed.
- **5 Brick Types:** Soft (1 HP), Medium (2 HP), Hard (3 HP), indestructible Gold (`G`), and explosive TNT (`X` — 3×3 blast radius).
- **7 Power-Ups:** Expand (`E`), Shrink (`S`), Multi-Ball (`M`), Slow (`W`), Laser (`L`), FireBall (`F`), and Extra Life (`+`).
- **Visual Polish & Persistence:** Particles, floating score texts, combo tracking, optional terminal bell sound, and local high-score persistence (`breakout_hiscore.dat`).
- **Zero External Dependencies:** Pure Free Pascal RTL and `Generics.Collections`.

---

## 🎬 Demo & Screenshots

<p align="center">
  <img src="documentation/images/demo.gif" alt="Breakout DOS Edition running in an 80x24 ANSI terminal" width="760" /><br />
  <em>Recorded directly from an 80×24 ANSI terminal using VHS.</em>
</p>

---

## 🧠 Architecture

```mermaid
flowchart LR
    Input["Terminal Input (ConsoleAdapter)"] --> Engine["GameEngine (60 FPS Loop)"]
    Engine --> State["Active IGameState (Title / Playing / Paused / ...)"]
    State --> Physics["PhysicsEngine & LevelFactory"]
    Physics --> World["GameWorld & Entities"]
    World --> Bus["GameEventBus (Observer)"]
    State --> Buffer["ScreenBuffer (Double-Buffer ANSI)"]
    Buffer --> Terminal["ANSI Terminal (80x24)"]
```

---

## 🚀 Quick Start

> [!TIP]
> Just want to play? Download the prebuilt **Linux** or **Windows** binary from [Releases](https://github.com/bomrafinha/terminal-breakout-ansi/releases).

### Prerequisites

- **Free Pascal Compiler** (`fpc >= 3.2.2`) and/or **Lazarus** (`lazbuild`)
- An **ANSI-compatible UTF-8 terminal** (minimum **80×24** columns/rows)

### Installation & Run

```bash
# 1. Clone the repository
git clone https://github.com/bomrafinha/terminal-breakout-ansi.git
cd terminal-breakout-ansi

# 2. Build with Lazarus (recommended)
lazbuild BreakoutDOS.lpi

# 3. Run in an interactive terminal
./BreakoutDOS
```

> [!TIP]
> You can also compile directly with `fpc` without Lazarus. See [documentation/en/setup_guide.md](documentation/en/setup_guide.md) for the exact command and Windows notes.

---

## 💡 Usage & Examples

### Keyboard Controls

| Key(s) | Action |
| :--- | :--- |
| `←` / `A` / `H` | Move paddle left |
| `→` / `D` / `L` | Move paddle right |
| `Space` | Launch ball / fire dual lasers (when Laser power-up is active) |
| `Enter` | Confirm menu / start game |
| `P` | Pause / resume |
| `R` | Restart current game |
| `S` | Toggle sound |
| `Q` / `Esc` | Quit |

<details>
<summary><b>Brick & Power-Up Legend</b></summary>

| Symbol | Brick Type | Behavior |
| :---: | :--- | :--- |
| `1` | Soft | 1 HP colored brick |
| `2` | Medium | 2 HP reinforced brick |
| `3` | Hard | 3 HP armored brick |
| `G` | Gold | Indestructible brick |
| `X` | Explosive | TNT brick — destroys neighbors in a 3×3 radius |

| Power-Up | Effect |
| :--- | :--- |
| `[E]` Expand | Widens the paddle |
| `[S]` Shrink | Narrows the paddle (hazard) |
| `[M]` MultiBall | Spawns extra balls |
| `[W]` Slow | Reduces ball speed |
| `[L]` Laser | Enables dual laser shots (`Space`) |
| `[F]` FireBall | Ball pierces destructible bricks |
| `[+]` Extra Life | Grants an extra life (up to `MAX_LIVES = 5`) |

</details>

---

## 📁 Project Structure

```text
terminal-breakout-ansi/
├── BreakoutDOS.lpr                # Entry point
├── BreakoutDOS.lpi                # Lazarus project configuration
├── src/
│   ├── Core/                      # GameTypes, GameEvents, GameEventBus, GameWorld, GameEngine
│   ├── Domain/
│   │   ├── Entities/              # Paddle, Ball, Brick, PowerUp, LaserBolt, Particle, FloatingText
│   │   ├── Levels/                # LevelFactory (5 ASCII level blueprints)
│   │   └── Physics/               # PhysicsEngine (collision & deflection)
│   ├── Infrastructure/
│   │   └── Console/               # ConsoleAdapter (ANSI/input), ScreenBuffer (double buffering)
│   └── Presentation/
│       ├── HUD/                   # GameHUD (sidebar & high-score persistence)
│       └── States/                # IGameState & 6 concrete states
├── documentation/                 # Standardized documentation (en, pt-BR, es, images)
├── LICENSE                        # MIT License
├── README.md                      # English documentation (primary)
├── README.pt-BR.md                # Portuguese documentation
└── README.es.md                   # Spanish documentation
```

---

## 📚 Documentation

- [`documentation/en/setup_guide.md`](documentation/en/setup_guide.md) — Build instructions (`lazbuild` and `fpc`) and terminal requirements.
- [`documentation/en/architecture.md`](documentation/en/architecture.md) — Layered design, State Pattern, Event Bus, and constants.

---

## 🤖 AI Agent & IDE Support

- [`AGENTS.md`](AGENTS.md) — Universal instructions for AI coding agents.
- [`GEMINI.md`](GEMINI.md) — Short bridge summary for Google Antigravity.
- [`.github/copilot-instructions.md`](.github/copilot-instructions.md) — GitHub Copilot & VS Code context.

---

## 🗺️ Roadmap

- [x] Core 60 FPS game loop and ANSI double-buffered renderer
- [x] 5 playable levels, 5 brick types, and 7 power-ups
- [x] Local high-score persistence (`breakout_hiscore.dat`)
- [x] Multilingual documentation (EN / PT-BR / ES) and AI support files
- [x] Recorded terminal gameplay GIF in `documentation/images/demo.gif`
- [x] Automated unit tests (`tests/BreakoutTests.lpr`) and Linux/Windows CI + Releases
- [x] Versioning scheme: `<yearsOfProject>.<releaseMonth>.<releaseNumber>` (e.g., `v1.12.1`)

See the [open issues](https://github.com/bomrafinha/terminal-breakout-ansi/issues) for a full list of proposed features and known issues.

---

## 🤝 Contributing

Contributions are welcome!

1. Fork the repository.
2. Create a feature branch (`git checkout -b feature/my-feature`).
3. Commit your changes (`git commit -m "feat: add my feature"`).
4. Push to the branch (`git push origin feature/my-feature`).
5. Open a Pull Request.

> [!NOTE]
> Use GitHub issue labels (`bug`, `enhancement`, `feature`, `documentation`) and reference resolved issues in commits (e.g., `Fixes #12`).

---

## 👤 Author & Credits

Developed by **Rafael Rossa (`@bomrafinha`)**.

<p align="center">
  <a href="https://github.com/bomrafinha"><img src="https://img.shields.io/badge/GitHub-%23121011?style=plastic&logo=github&logoColor=white" alt="GitHub" /></a>
  <a href="https://www.linkedin.com/in/bomrafinha/"><img src="https://img.shields.io/badge/LinkedIn-%230077B5?style=plastic" alt="LinkedIn" /></a>
  <a href="https://www.youtube.com/bomrafinha"><img src="https://img.shields.io/badge/YouTube-%23FF0000?style=plastic&logo=youtube&logoColor=white" alt="YouTube" /></a>
  <a href="https://www.bomrafinha.dev"><img src="https://img.shields.io/badge/Blog-%23000000?style=plastic&logo=blogger&logoColor=white" alt="Blog" /></a>
</p>

---

## 📄 License

Distributed under the MIT License. See [`LICENSE`](./LICENSE) for details.
