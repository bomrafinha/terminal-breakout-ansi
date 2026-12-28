---
description: Compila BreakoutDOS.lpi e executa checagem rápida de integridade do repositório.
---

> Espelho de [.github/prompts/build-and-check.prompt.md](../../.github/prompts/build-and-check.prompt.md).

Leia inicialmente `AGENTS.md` e `BreakoutDOS.lpi`.

1. Confirme se toda unit `.pas` em `src/` está listada em `BreakoutDOS.lpi`.
2. Execute `lazbuild BreakoutDOS.lpi` (sem executar `./BreakoutDOS`, pois é interativo).
3. Reporte erros ou warnings reais do compilador.
4. Verifique `git status -s` garantindo que `lib/`, `BreakoutDOS`, `BreakoutDOS.lps` e `breakout_hiscore.dat` estejam ignorados.
5. Separe claramente **Implementado**, **Validado** e **Pendente**.
