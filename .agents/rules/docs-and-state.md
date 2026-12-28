---
name: Documentação e Estado Local
description: Isolamento entre documentação ativa (documentation/), histórico (docs/) e proteção do arquivo de recorde local.
applyTo: "{docs/**,documentation/**,*.md,breakout_hiscore.dat}"
---

> Espelho de [.github/instructions/docs-and-state.instructions.md](../../.github/instructions/docs-and-state.instructions.md).

## Obrigatório
- Tratar `docs/rodada-01.md` a `docs/rodada-06.md` como **histórico somente leitura**; novas decisões e documentação viva vão em `documentation/` e `README*.md`.
- Usar exclusivamente **caminhos relativos** em links Markdown e referências internas.
- Manter codificação UTF-8 em todos os `.md`.
- Proteger `breakout_hiscore.dat` como arquivo de estado local do usuário (listado no `.gitignore`).
- Separar fatos confirmados (lidos no código/saída real) de hipóteses ou pendências.

## Proibido
- Reescrever ou apagar `docs/rodada-*.md`.
- Incluir caminhos absolutos de máquina/usuário, credenciais ou dados pessoais.
- Versionar ou sobrescrever `breakout_hiscore.dat` com dados fictícios.
