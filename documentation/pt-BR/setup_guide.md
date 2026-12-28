# Guia de Configuração — Breakout DOS Edition

## Requisitos

- **Free Pascal Compiler (`fpc`)** 3.2.2 ou superior.
- **Lazarus (`lazbuild`)** opcional (recomendado para compilar diretamente via `BreakoutDOS.lpi`).
- **Terminal:** terminal com suporte a UTF-8 e sequências de escape ANSI (mínimo **80×24**).

## Compilação no Linux

### Opção 1: Lazarus (`lazbuild`)

```bash
lazbuild BreakoutDOS.lpi
./BreakoutDOS
```

Para uma recompilação limpa:

```bash
lazbuild --build-all BreakoutDOS.lpi
```

### Opção 2: Free Pascal CLI (`fpc`)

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

- Abra `BreakoutDOS.lpi` no **Lazarus** e compile/execute, ou use `lazbuild BreakoutDOS.lpi`.
- Utilize o **Windows Terminal** (ou outro terminal compatível com ANSI/UTF-8) com tamanho mínimo de **80×24** para que as molduras e as 16 cores sejam exibidas corretamente.

## Arquivo de Recorde

O jogo grava o recorde local em `breakout_hiscore.dat` (constante `HIGHSCORE_FILE` em `src/Core/GameTypes.pas`). Esse arquivo é mantido fora do Git pelo `.gitignore`.
