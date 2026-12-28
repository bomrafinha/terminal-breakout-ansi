# Setup Guide — Breakout DOS Edition

## Requirements

- **Free Pascal Compiler (`fpc`)** 3.2.2 or newer.
- **Lazarus (`lazbuild`)** optional (recommended for building directly from `BreakoutDOS.lpi`).
- **Terminal:** UTF-8 capable terminal supporting ANSI escape sequences (at least **80×24**).

## Building on Linux

### Option 1: Lazarus (`lazbuild`)

```bash
lazbuild BreakoutDOS.lpi
./BreakoutDOS
```

For a clean rebuild:

```bash
lazbuild --build-all BreakoutDOS.lpi
```

### Option 2: Free Pascal CLI (`fpc`)

```bash
mkdir -p lib/x86_64-linux
fpc -Mobjfpc -Sh -FUlib/x86_64-linux \
  -Fusrc/Core \
  -Fusrc/Infrastructure/Console \
  -Fusrc/Domain/Entities \
  -Fusrc/Domain/Levels \
  -Fusrc/Domain/Physics \
  -Fusrc/Presentation/HUD \
  -Fusrc/Presentation/States \
  BreakoutDOS.lpr
./BreakoutDOS
```

## Notes for Windows

- Open `BreakoutDOS.lpi` in **Lazarus** and build/run, or invoke `lazbuild BreakoutDOS.lpi`.
- Use **Windows Terminal** (or another ANSI/UTF-8 terminal) sized to at least **80×24** so box-drawing glyphs and 16-color codes render properly.

## High-Score File

The game stores the local high score in `breakout_hiscore.dat` (defined by `HIGHSCORE_FILE` in `src/Core/GameTypes.pas`). This file is intentionally excluded from Git via `.gitignore`.
