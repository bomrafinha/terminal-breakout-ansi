---
name: Arquitetura Pascal e Game Loop
description: Regras para units Object Pascal/Free Pascal, camadas, memória, loop 60 FPS e renderização ANSI.
applyTo: "**/*.{pas,lpr,lpi}"
---

> Espelho de [.github/instructions/pascal-architecture.instructions.md](../../.github/instructions/pascal-architecture.instructions.md).

## Obrigatório
- Usar `{$mode objfpc}{$H+}` e cabeçalho conciso em português (`pt-BR`), codificação UTF-8.
- Manter separação de camadas: `src/Core` (tipos, eventos, mundo, engine), `src/Domain` (entidades, fases, física), `src/Infrastructure/Console` (ANSI e input), `src/Presentation` (HUD e estados).
- Registrar toda nova unit `.pas` em `BreakoutDOS.lpi` (`<Units>` e `<OtherUnitFiles>` se criar nova pasta).
- Liberar todo objeto criado manualmente em `Destroy` ou `finally`.
- Garantir restauração segura do terminal em `ConsoleAdapter.Shutdown` via `try ... finally`.
- Preservar constantes e contratos de simulação (`SCREEN_WIDTH = 80`, `SCREEN_HEIGHT = 24`, `TARGET_FPS = 60`, `MAX_DELTA_TIME = 0.05`, `HIGHSCORE_FILE`).

## Proibido
- Acoplar lógica de física/colisão diretamente a sequências ANSI de `ConsoleAdapter`.
- Introduzir dependências externas, banco de dados ou chamadas de rede sem aprovação explícita.
- Alterar `BreakoutDOS.lps` (sessão local da IDE) manualmente.
- Alterar codificação de arquivos UTF-8.

## Validação
- Compilar com `lazbuild BreakoutDOS.lpi` após qualquer edição em `.pas`, `.lpr` ou `.lpi`.
- Verificar e reportar erros ou warnings relevantes emitidos pelo compilador.
