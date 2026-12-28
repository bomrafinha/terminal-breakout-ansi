# Copilot Instructions — Breakout DOS Edition (`terminal-breakout-ansi`)

> Paridade semântica com [AGENTS.md](../AGENTS.md). Mantenha ambos sincronizados ao alterar regras globais.

## Visão Geral e Arquitetura
Jogo terminal estilo Breakout em **Object Pascal / Free Pascal** (`fpc`, projeto Lazarus `BreakoutDOS.lpi`), renderizado via ANSI 16 cores (80×24) com double-buffering e loop de 60 FPS.

- `BreakoutDOS.lpr` / `BreakoutDOS.lpi` — ponto de entrada e definição de build/units
- `src/Core/` — tipos (`GameTypes`), eventos (`GameEvents`, `GameEventBus`), mundo (`GameWorld`) e loop (`GameEngine`)
- `src/Domain/` — entidades (`Entities/`), geração de fases (`Levels/`) e física/colisão (`Physics/`)
- `src/Infrastructure/Console/` — adaptador de terminal ANSI/input (`ConsoleAdapter`) e buffer duplo (`ScreenBuffer`)
- `src/Presentation/` — painel lateral/recorde (`HUD/GameHUD`) e máquina de estados (`States/`, `IGameState`)

## Fontes de Verdade e Isolamento
- **Ativas:** `src/`, `BreakoutDOS.lpi`, `BreakoutDOS.lpr` e `documentation/`.
- **Histórico de rodadas:** migrado para issues fechadas no GitHub (`#1`–`#13`).
- **Ignorar leitura:** `lib/`, binário `BreakoutDOS`, `BreakoutDOS.lps` e `.github/modernize/.runtime/`.

## Invariantes Críticos
- Sem banco de dados, APIs externas ou servidores MCP.
- Proteger `breakout_hiscore.dat` (`HIGHSCORE_FILE` em `src/Core/GameTypes.pas`) — não versionar nem sobrescrever.
- Preservar `TARGET_FPS = 60`, `MAX_DELTA_TIME = 0.05`, grade 80×24, double-buffering ANSI e restauração do terminal em `ConsoleAdapter.Shutdown`.
- Toda nova unit `.pas` deve ser adicionada a `BreakoutDOS.lpi`.
- Liberar instâncias manualmente em `Destroy`/`finally`.

## Build, Execução e Convenções
- **Build autorizado:** `lazbuild BreakoutDOS.lpi` (ou `fpc` com os mesmos unit paths do `.lpi`).
- **Não executar** `./BreakoutDOS` automaticamente em sessões não interativas.
- **Testes:** não há suíte automatizada; não inventar comandos.
- **Idioma e encoding:** `pt-BR` e UTF-8; caminhos apenas relativos.
- **Git e versionamento:** livre quando solicitado; nunca versionar binários, `lib/`, `BreakoutDOS.lps` ou `breakout_hiscore.dat`. Versões seguem `anosDoProjeto.mêsDoRelease.númeroDoRelease` (ex.: `v1.12.1`), disparando Release automática no GitHub Actions.
- **Apoio:** regras em `.github/instructions/`, skill em `.github/skills/build-validate/`, prompt em `.github/prompts/build-and-check.prompt.md`.
