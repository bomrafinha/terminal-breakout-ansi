# GEMINI.md — Breakout DOS Edition

Consulte [AGENTS.md](./AGENTS.md) como fonte completa de instruções do projeto.

Resumo executivo dos pontos críticos:
- **Stack:** Object Pascal / Free Pascal (`fpc`, Lazarus `BreakoutDOS.lpi`), jogo terminal ANSI 80×24 a 60 FPS.
- **Arquitetura:** `src/Core`, `src/Domain`, `src/Infrastructure/Console`, `src/Presentation`; novas units exigem registro em `BreakoutDOS.lpi`.
- **Build:** autorizado via `lazbuild BreakoutDOS.lpi`; **não** executar `./BreakoutDOS` automaticamente (interativo/TTY).
- **Persistência e isolamento:** proteger `breakout_hiscore.dat`; ignorar `lib/` e `BreakoutDOS.lps`.
- **Idioma e encoding:** `pt-BR` e UTF-8 em todo o projeto; usar apenas caminhos relativos.
- **Git e versionamento:** livre quando solicitado; nunca versionar binários, `lib/`, `BreakoutDOS.lps` ou `breakout_hiscore.dat`. Versões seguem `anosDoProjeto.mêsDoRelease.númeroDoRelease` (ex.: `v1.12.1`).
