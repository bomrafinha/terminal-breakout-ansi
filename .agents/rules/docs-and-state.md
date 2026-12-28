---
name: Documentação e Estado Local
description: Padrões de documentação em documentation/ e README*.md e proteção do arquivo de recorde local.
applyTo: "{documentation/**,*.md,breakout_hiscore.dat}"
---

> Espelho de [.github/instructions/docs-and-state.instructions.md](../../.github/instructions/docs-and-state.instructions.md).

## Obrigatório
- Manter documentação viva em `documentation/` e nos 3 READMEs (`README.md`, `README.pt-BR.md`, `README.es.md`).
- Usar exclusivamente **caminhos relativos** em links Markdown e referências internas.
- Manter codificação UTF-8 em todos os `.md`.
- Proteger `breakout_hiscore.dat` como arquivo de estado local do usuário (listado no `.gitignore`).
- Separar fatos confirmados (lidos no código/saída real) de hipóteses ou pendências.

## Proibido
- Incluir caminhos absolutos de máquina/usuário, credenciais ou dados pessoais.
- Versionar ou sobrescrever `breakout_hiscore.dat` com dados fictícios.
