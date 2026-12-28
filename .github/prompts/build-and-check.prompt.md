---
name: build-and-check
description: Compila BreakoutDOS.lpi e executa checagem rápida de integridade do repositório.
argument-hint: "[contexto ou arquivos alterados]"
---

Leia inicialmente:
- `AGENTS.md`
- `BreakoutDOS.lpi`

Regras fixas:
- Usar apenas comandos reais (`lazbuild BreakoutDOS.lpi` ou `fpc` conforme a skill `build-validate`).
- Não executar `./BreakoutDOS` em sessão não interativa.
- Não tocar em `docs/rodada-*.md` nem em `breakout_hiscore.dat`.

Tarefa:
1. Confirme se toda unit `.pas` em `src/` está listada em `BreakoutDOS.lpi`.
2. Execute o build e reporte erros ou warnings relevantes.
3. Verifique `git status -s` e informe se há artefatos de build ou arquivos locais expostos.
4. Entregue a saída classificando: **Implementado**, **Validado** e **Pendente**.

Contexto adicional: ${input}
