# Guía de Configuración — Breakout DOS Edition

## Requisitos

- **Free Pascal Compiler (`fpc`)** 3.2.2 o superior.
- **Lazarus (`lazbuild`)** opcional (recomendado para compilar directamente desde `BreakoutDOS.lpi`).
- **Terminal:** terminal compatible con UTF-8 y secuencias de escape ANSI (mínimo **80×24**).

## Compilación en Linux

### Opción 1: Lazarus (`lazbuild`)

```bash
lazbuild BreakoutDOS.lpi
./BreakoutDOS
```

Para una recompilación limpia:

```bash
lazbuild --build-all BreakoutDOS.lpi
```

### Opción 2: Free Pascal CLI (`fpc`)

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

## Notas para Windows

- Abre `BreakoutDOS.lpi` en **Lazarus** y compila/ejecuta, o ejecuta `lazbuild BreakoutDOS.lpi`.
- Utiliza **Windows Terminal** (u otra terminal compatible con ANSI/UTF-8) con tamaño mínimo de **80×24** para que los caracteres de borde y los 16 colores se muestren correctamente.

## Archivo de Récord

El juego guarda el récord local en `breakout_hiscore.dat` (constante `HIGHSCORE_FILE` en `src/Core/GameTypes.pas`). Este archivo está excluido de Git mediante `.gitignore`.
