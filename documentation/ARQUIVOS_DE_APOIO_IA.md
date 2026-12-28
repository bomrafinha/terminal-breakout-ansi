# Relatório — Arquivos de Apoio para IA

> Gerado conforme o protocolo [PADRAO_PROJETO_IA.md] (removido após conclusão, conforme solicitação do usuário).

## 1. Ambiente Detectado e Modo Aplicado
- **Ambiente detectado:** Google Antigravity (nenhum arquivo de apoio pré-existente).
- **Modo aplicado:** Paridade completa **VS Code (GitHub Copilot) + Google Antigravity**.
- **Nível de cerimônia:** **Nível 2 — Intermediário** (adequado a um jogo terminal modular em Object Pascal/Free Pascal sem banco de dados, APIs externas ou servidores MCP).
- **Decisões confirmadas pelo usuário:**
  - Git: livre (commits/pushes permitidos quando solicitados).
  - Build: autorizado (`lazbuild` / `fpc`), sem executar `./BreakoutDOS` automaticamente (interativo/TTY).
  - `docs/rodada-01.md` a `docs/rodada-06.md`: mantidos como histórico somente leitura.
  - `documentation/PADRAO_PROJETO_IA.md`: removido após concluir esta etapa.

## 2. Arquivos Criados

| Onde (caminho relativo) | O que | Para que | Por que (evidência do projeto) |
|---|---|---|---|
| `.gitignore` | Regras de ignorar arquivos | Evitar versionar binários, caches, sessão local e recorde | Não existia `.gitignore`; existem `BreakoutDOS`, `lib/`, `BreakoutDOS.lps` e `HIGHSCORE_FILE = 'breakout_hiscore.dat'` |
| `AGENTS.md` | Instruções globais universais | Fonte principal enxuta para Antigravity e agentes compatíveis | Centralizar invariantes, build real (`lazbuild`/`fpc`), arquitetura em `src/` e isolamento de `docs/` |
| `GEMINI.md` | Ponte curta | Apontar para `AGENTS.md` com resumo executivo | Padrão de descoberta rápida no Antigravity sem duplicar regras |
| `terminal-breakout-ansi.code-workspace` | Workspace VS Code | Configuração portátil com UTF-8 e exclusão de `lib/` | Facilita abertura no VS Code usando apenas caminhos relativos |
| `.github/copilot-instructions.md` | Instruções globais Copilot | Paridade semântica com `AGENTS.md` | Garante o mesmo contexto no VS Code / GitHub Copilot |
| `.github/instructions/pascal-architecture.instructions.md` | Regra escopada (`**/*.{pas,lpr,lpi}`) | Proteger camadas, memória, loop 60 FPS e registro no `.lpi` | Projeto possui 25 units `.pas` organizadas em `Core`, `Domain`, `Infrastructure`, `Presentation` |
| `.agents/rules/pascal-architecture.md` | Espelho Antigravity | Mesma regra de arquitetura Pascal no Antigravity | Paridade VS Code + Antigravity |
| `.github/instructions/docs-and-state.instructions.md` | Regra escopada (docs e recorde) | Isolar `docs/` histórico, exigir caminhos relativos e proteger `breakout_hiscore.dat` | Existem duas pastas (`docs/` histórico e `documentation/` ativa) e arquivo local de recorde |
| `.agents/rules/docs-and-state.md` | Espelho Antigravity | Mesma regra de documentação/estado no Antigravity | Paridade VS Code + Antigravity |
| `.github/skills/build-validate/SKILL.md` | Skill `build-validate` | Procedimento reproduzível de build com `lazbuild`/`fpc` e checagem de `git status` | Build recorrente em projeto Lazarus/FPC sem suíte de testes |
| `.agents/skills.json` | Apontamento de skills | Reusar `.github/skills` como fonte única sem duplicação | Evitar drift entre VS Code e Antigravity |
| `.github/prompts/build-and-check.prompt.md` | Prompt reutilizável | Acionar build e checagem rápida sob demanda no VS Code | Rotina repetitiva após alterações em units Pascal |
| `.agents/workflows/build-and-check.md` | Workflow espelho | Mesmo fluxo no Antigravity | Paridade VS Code + Antigravity |
| `documentation/ARQUIVOS_DE_APOIO_IA.md` | Este relatório | Registrar o que foi criado, omitido e validado | Requisito obrigatório da etapa 0.5 do padrão |

## 3. Itens Intencionalmente Omitidos (Anti-Engessamento)
- **Regras/skills/MCP de banco de dados:** o projeto não utiliza banco de dados.
- **`.vscode/mcp.json` / `.agents/mcp_config.json` / `.github/mcp/`:** não há servidores MCP homologados ou integrações externas.
- **Agentes especializados (`.github/agents/`):** desnecessários para o porte atual (aplicação única com 25 units).
- **Hooks `PreToolUse`/`PostToolUse` e testes de hooks:** não há risco operacional crítico (rede, banco, produção) nem suíte de testes automatizados que justifiquem interceptação de ferramentas.

## 4. Pendências ou Decisões em Aberto
- Nenhuma pendência crítica de IA em aberto.
- Observação: `BreakoutDOS`, `lib/` e `BreakoutDOS.lps` já estão no diretório de trabalho; se já estiverem rastreados pelo Git, o `.gitignore` só impedirá **novos** arquivos não rastreados (avaliar `git rm --cached` apenas se o usuário desejar).

## 5. Validações Executadas
- `python3` (validação JSON): **OK** (`.agents/skills.json` e `terminal-breakout-ansi.code-workspace`).
- `python3` (validação de links relativos e ausência de caminhos absolutos nos 10 arquivos Markdown de apoio): **OK** (`LINKS OK`).
- `lazbuild BreakoutDOS.lpi`: **OK** (`4263 lines compiled, 1.6 sec`, 0 erros, 0 warnings, 3 hints, 15 notes).
