# Architecture — Breakout DOS Edition

## Overview

The codebase is organized into four decoupled layers using Object Pascal (`{$mode objfpc}{$H+}`) with zero external dependencies:

| Layer | Path | Responsibility |
| :--- | :--- | :--- |
| **Core** | `src/Core/` | Shared types/constants (`GameTypes`), event bus (`GameEvents`, `GameEventBus`), world state (`GameWorld`), main 60 FPS loop (`GameEngine`). |
| **Domain** | `src/Domain/` | Entities (`Paddle`, `Ball`, `Brick`, `PowerUp`, `LaserBolt`, `Particle`, `FloatingText`), ASCII level blueprints (`LevelFactory`), collision/deflection (`PhysicsEngine`). |
| **Infrastructure** | `src/Infrastructure/Console/` | Non-blocking terminal I/O and ANSI control (`ConsoleAdapter`), diff-based virtual screen buffer (`ScreenBuffer`). |
| **Presentation** | `src/Presentation/` | Sidebar HUD and high-score persistence (`GameHUD`), State Pattern (`IGameState`, `BaseGameState`, and 6 concrete states). |

## Design Patterns

- **Facade / Game Loop (`TGameEngine`):** initializes console, world, and states; clamps `dt` to `MAX_DELTA_TIME = 0.05`; targets `TARGET_FPS = 60`; restores terminal inside `try ... finally`.
- **State Pattern (`IGameState`):** isolates `Title`, `Playing`, `Paused`, `LevelClear`, `GameOver`, and `Victory`.
- **Observer Pattern (`GameEventBus`):** decouples gameplay events (brick hit/destroyed, combo, power-up, life lost, etc.) from presentation reactions.
- **Factory Method (`TLevelFactory`):** builds the 5 ASCII levels (`11×9` grid) with progressive ball speed bonuses.
- **Double Buffering (`TScreenBuffer`):** compares virtual cells (`TScreenCell`) to emit only changed glyphs/colors to the ANSI terminal.

## Core Constants (`src/Core/GameTypes.pas`)

- Screen size: `80×24` (`FIELD_WIDTH = 56`, `FIELD_HEIGHT = 22`, `SIDEBAR_WIDTH = 19`)
- Brick grid: `11×9` (`BRICK_WIDTH = 5`, `BRICK_HEIGHT = 1`)
- Lives: `INITIAL_LIVES = 3`, `MAX_LIVES = 5`
- Speeds: `BALL_BASE_SPEED = 16.5`, `BALL_MIN_SPEED = 11.0`, `BALL_MAX_SPEED = 31.0`, `PADDLE_SPEED = 52.0`
- Timers: `POWERUP_DURATION = 10.0` s, `LASER_COOLDOWN = 0.28` s
- High score file: `HIGHSCORE_FILE = 'breakout_hiscore.dat'`

## State Machine Flow

```mermaid
stateDiagram-v2
    [*] --> Title
    Title --> Playing: Start (Enter/Space)
    Playing --> Paused: P
    Paused --> Playing: P
    Playing --> LevelClear: All destructible bricks cleared
    LevelClear --> Playing: Next level
    LevelClear --> Victory: Final level cleared
    Playing --> GameOver: Lives == 0
    GameOver --> Playing: Restart (R/Enter)
    Victory --> Playing: Restart (R/Enter)
```
