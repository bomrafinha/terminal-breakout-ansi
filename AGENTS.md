# AGENTS.md — Breakout DOS Edition (`terminal-breakout-ansi`)

> **Arquivos de apoio** neste repositório: instruções globais (`AGENTS.md`, `GEMINI.md`, `.github/copilot-instructions.md`), regras escopadas (`.github/instructions/`, `.agents/rules/`), skill (`.github/skills/` + `.agents/skills.json`) e prompt/workflow (`.github/prompts/`, `.agents/workflows/`).

## Visão Geral e Arquitetura
Jogo terminal estilo Breakout em **Object Pascal / Free Pascal** (`fpc`, projeto Lazarus `BreakoutDOS.lpi`), renderizado via ANSI 16 cores (80×24) com double-buffering e loop de 60 FPS.

- `BreakoutDOS.lpr` / `BreakoutDOS.lpi` — ponto de entrada e definição de build/units
- `src/Core/` — tipos (`GameTypes`), eventos (`GameEvents`, `GameEventBus`), estado do mundo (`GameWorld`) e loop (`GameEngine`)
- `src/Domain/` — entidades (`Entities/`), geração de fases (`Levels/`) e física/colisão (`Physics/`)
- `src/Infrastructure/Console/` — adaptador de terminal ANSI/input (`ConsoleAdapter`) e buffer duplo (`ScreenBuffer`)
- `src/Presentation/` — painel lateral/recorde (`HUD/GameHUD`) e máquina de estados (`States/`, `IGameState`)

## Fontes de Verdade e Isolamento de Contexto
- **Ativas:** código em `src/`, `BreakoutDOS.lpi`, `BreakoutDOS.lpr` e documentação corrente em `documentation/`.
- **Histórico de rodadas:** migrado para issues fechadas no GitHub (`#1`–`#13`).
- **Ignorar leitura:** `lib/`, binário `BreakoutDOS`, `BreakoutDOS.lps` e `.github/modernize/.runtime/`.

## Invariantes Críticos
- **Sem banco de dados, rede ou MCP:** o projeto não usa DB, APIs externas ou servidores MCP.
- **Persistência local protegida:** `breakout_hiscore.dat` (`HIGHSCORE_FILE` em `src/Core/GameTypes.pas`) é estado local do usuário; não versionar nem sobrescrever/corromper.
- **Game loop e renderização:** preservar `TARGET_FPS = 60`, clamp de `dt` (`MAX_DELTA_TIME = 0.05`), grade 80×24, double-buffering ANSI e desacoplamento `Core`/`Domain` vs. `Infrastructure`/`Presentation`.
- **Segurança de terminal:** `ConsoleAdapter.Shutdown` sempre deve restaurar o terminal (rodando em bloco `finally`).
- **Qualidade de memória:** liberar objetos criados manualmente em `Destroy`/`finally` (sem vazamentos).
- **Novas units:** toda nova unit `.pas` deve ser registrada em `BreakoutDOS.lpi` (e na `uses` correspondente).

## Build, Execução e Validação
- **Build autorizado pela IA:**
  - Lazarus: `lazbuild BreakoutDOS.lpi`
  - Free Pascal (alternativo, respeitando os unit paths de `BreakoutDOS.lpi`): `fpc -Mobjfpc -Sh -FUlib/x86_64-linux -Fusrc/Core -Fusrc/Infrastructure/Console -Fusrc/Domain/Entities -Fusrc/Domain/Levels -Fusrc/Domain/Physics -Fusrc/Presentation/HUD -Fusrc/Presentation/States BreakoutDOS.lpr`
- **Execução do jogo:** **não** executar `./BreakoutDOS` automaticamente em sessões não interativas (depende de TTY real).
- **Testes automatizados:** não há suíte de testes unitários configurada; não inventar comandos de teste.

## Convenções Gerais
- **Idioma e codificação:** português (`pt-BR`) em comentários, documentação e mensagens; **UTF-8** em todos os arquivos.
- **Caminhos relativos:** usar apenas caminhos relativos em links Markdown, configs e scripts.
- **Git:** política livre (commits/pushes permitidos quando solicitados pelo usuário). Nunca versionar binários, `lib/`, `BreakoutDOS.lps` ou `breakout_hiscore.dat`.
- **Versionamento:** `anosDoProjeto.mêsDoRelease.númeroDoRelease` (ex.: `1.12.1` — tag `v1.12.1`). Tags `v*` acionam o GitHub Actions para publicar binários Linux e Windows na aba Releases.
- **Estilo Pascal:** `{$mode objfpc}{$H+}`, cabeçalho breve em português nas units, nomes de tipos com prefixo `T`/`I`, campos privados com `F`.

## Mapa de Apoio (Carregamento Progressivo)
- **Regras escopadas:** `.github/instructions/` (espelho em `.agents/rules/`)
  - `pascal-architecture` — invariantes de Pascal, camadas, memória e loop 60 FPS
  - `docs-and-state` — padrões de `documentation/`, `README*.md` e proteção de `breakout_hiscore.dat`
- **Skill:** `.github/skills/build-validate/SKILL.md` (referenciada por `.agents/skills.json`) — compilar e validar o projeto com `lazbuild`/`fpc`
- **Prompt / Workflow:** `.github/prompts/build-and-check.prompt.md` e `.agents/workflows/build-and-check.md`

## Critérios de Saída
1. Mudanças restritas ao escopo pedido e novas units registradas em `BreakoutDOS.lpi`.
2. Build executado com `lazbuild BreakoutDOS.lpi` sem erros (reportar comandos reais e warnings relevantes).
3. Nenhum arquivo sensível, caminho absoluto ou artefato de build deixado para commit.
4. Separar claramente o que foi **implementado** do que foi **validado**.
