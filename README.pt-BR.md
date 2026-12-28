<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/English-EN-0052CC?style=plastic" alt="English" /></a>
  <img src="https://img.shields.io/badge/Idioma-Portugu%C3%AAs%20(Atual)-009C3B?style=plastic" alt="Português (Brasil)" />
  <a href="README.es.md"><img src="https://img.shields.io/badge/Espa%C3%B1ol-ES-AA151B?style=plastic" alt="Español" /></a>
</p>

<h1 align="center">Breakout DOS Edition</h1>

<p align="center">
  <strong>Um jogo Breakout retrô para terminal ANSI construído em Object Pascal / Free Pascal.</strong><br />
  Estética clássica DOS 80×24, renderização 16 cores com double-buffering, loop a 60 FPS, 5 fases e 7 power-ups.
</p>

<!-- Linha 1: Release, Atividade, Comunidade e Licença (style=plastic) -->
<p align="center">
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/releases">
    <img src="https://img.shields.io/github/v/release/bomrafinha/terminal-breakout-ansi?style=plastic&color=brightgreen" alt="Release" />
  </a>
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/commits/master">
    <img src="https://img.shields.io/github/last-commit/bomrafinha/terminal-breakout-ansi?style=plastic&color=blue" alt="Último Commit" />
  </a>
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/stargazers">
    <img src="https://img.shields.io/github/stars/bomrafinha/terminal-breakout-ansi?style=plastic&color=yellow" alt="Stars" />
  </a>
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/issues">
    <img src="https://img.shields.io/github/issues/bomrafinha/terminal-breakout-ansi?style=plastic&color=orange" alt="Issues" />
  </a>
  <a href="./LICENSE">
    <img src="https://img.shields.io/github/license/bomrafinha/terminal-breakout-ansi?style=plastic&color=lightgrey" alt="Licença" />
  </a>
</p>

<!-- Linha 2: Stack e Plataformas (style=plastic) -->
<p align="center">
  <img src="https://img.shields.io/badge/Object%20Pascal-B22222?style=plastic&logo=delphi&logoColor=white" alt="Object Pascal" />
  <img src="https://img.shields.io/badge/Lazarus-000000?style=plastic&logo=lazarus&logoColor=white" alt="Lazarus" />
  <img src="https://img.shields.io/badge/Dependencies-None-brightgreen?style=plastic" alt="Sem Dependências" />
  <img src="https://img.shields.io/badge/Linux-FCC624?style=plastic&logo=linux&logoColor=black" alt="Linux" />
  <img src="https://img.shields.io/badge/Windows-0078D6?style=plastic" alt="Windows" />
</p>

<p align="center">
  <a href="#-início-rápido">Início Rápido</a> ·
  <a href="#-demonstração-e-capturas-de-tela">Demo</a> ·
  <a href="#-uso-e-exemplos">Controles</a> ·
  <a href="#-arquitetura">Arquitetura</a> ·
  <a href="#-documentação">Documentação</a> ·
  <a href="https://github.com/bomrafinha/terminal-breakout-ansi/issues">Reportar Bug</a>
</p>

---

<p align="center">
  <img src="documentation/images/demo.gif" alt="Demonstração do Breakout DOS Edition" width="760" />
</p>

---

## 📌 Sumário

- [Sobre o Projeto](#-sobre-o-projeto)
- [Principais Funcionalidades](#-principais-funcionalidades)
- [Demonstração e Capturas de Tela](#-demonstração-e-capturas-de-tela)
- [Arquitetura](#-arquitetura)
- [Início Rápido](#-início-rápido)
- [Uso e Exemplos](#-uso-e-exemplos)
- [Estrutura do Projeto](#-estrutura-do-projeto)
- [Documentação](#-documentação)
- [Suporte a Agentes de IA e IDEs](#-suporte-a-agentes-de-ia-e-ides)
- [Roadmap](#-roadmap)
- [Como Contribuir](#-como-contribuir)
- [Autoria e Créditos](#-autoria-e-créditos)
- [Licença](#-licença)

---

## 🎯 Sobre o Projeto

**Breakout DOS Edition** (`terminal-breakout-ansi`) traz a experiência clássica de quebra-blocos diretamente para o terminal usando **Object Pascal / Free Pascal** puro e sequências de escape ANSI.

O projeto combina o visual nostálgico **CGA/EGA/VGA 16 cores (80×24)** com arquitetura limpa: camadas desacopladas, State Pattern, Observer Event Bus, fases via Factory Method e double-buffering incremental no console.

---

## ✨ Principais Funcionalidades

- **Motor ANSI 80×24 Clássico:** paleta DOS de 16 cores com bordas UTF-8 e double-buffering por diferença (`ScreenBuffer`).
- **5 Fases:** `RAINBOW WALL`, `PYRAMID FORT`, `SPACE INVADER`, `DIAMOND CORE` e `DOS FORTRESS`, com aumento progressivo de velocidade.
- **5 Tipos de Bloco:** Soft (1 HP), Medium (2 HP), Hard (3 HP), Gold indestrutível (`G`) e Explosive TNT (`X` — explosão 3×3).
- **7 Power-Ups:** Expand (`E`), Shrink (`S`), MultiBall (`M`), Slow (`W`), Laser (`L`), FireBall (`F`) e Extra Life (`+`).
- **Acabamento e Persistência:** partículas, textos flutuantes, combo, som opcional e recorde local salvo em `breakout_hiscore.dat`.
- **Zero Dependências Externas:** apenas RTL do Free Pascal e `Generics.Collections`.

---

## 🎬 Demonstração e Capturas de Tela

<p align="center">
  <img src="documentation/images/demo.gif" alt="Breakout DOS Edition em execução em terminal ANSI 80x24" width="760" /><br />
  <em>Gravado diretamente em um terminal ANSI 80×24 usando VHS.</em>
</p>

---

## 🧠 Arquitetura

```mermaid
flowchart LR
    Input["Entrada do Terminal (ConsoleAdapter)"] --> Engine["GameEngine (Loop 60 FPS)"]
    Engine --> State["IGameState Ativo (Title / Playing / Paused / ...)"]
    State --> Physics["PhysicsEngine e LevelFactory"]
    Physics --> World["GameWorld e Entidades"]
    World --> Bus["GameEventBus (Observer)"]
    State --> Buffer["ScreenBuffer (Double-Buffer ANSI)"]
    Buffer --> Terminal["Terminal ANSI (80x24)"]
```

---

## 🚀 Início Rápido

> [!TIP]
> Quer só jogar? Baixe o binário pronto para **Linux** ou **Windows** em [Releases](https://github.com/bomrafinha/terminal-breakout-ansi/releases).

### Pré-requisitos

- **Compilador Free Pascal** (`fpc >= 3.2.2`) e/ou **Lazarus** (`lazbuild`)
- **Terminal UTF-8 compatível com ANSI** (mínimo **80×24** colunas/linhas)

### Instalação e Execução

```bash
# 1. Clone o repositório
git clone https://github.com/bomrafinha/terminal-breakout-ansi.git
cd terminal-breakout-ansi

# 2. Compile com Lazarus (recomendado)
lazbuild BreakoutDOS.lpi

# 3. Execute em um terminal interativo
./BreakoutDOS
```

> [!TIP]
> Também é possível compilar diretamente via `fpc` sem o Lazarus. Veja [documentation/pt-BR/setup_guide.md](documentation/pt-BR/setup_guide.md) para o comando completo e notas para Windows.

---

## 💡 Uso e Exemplos

### Controles do Teclado

| Tecla(s) | Ação |
| :--- | :--- |
| `←` / `A` / `H` | Mover raquete para a esquerda |
| `→` / `D` / `L` | Mover raquete para a direita |
| `Espaço` | Lançar bola / disparar lasers duplos (com power-up Laser ativo) |
| `Enter` | Confirmar menu / iniciar partida |
| `P` | Pausar / retomar |
| `R` | Reiniciar partida atual |
| `S` | Alternar som |
| `Q` / `Esc` | Sair |

<details>
<summary><b>Legenda de Blocos e Power-Ups</b></summary>

| Símbolo | Tipo de Bloco | Comportamento |
| :---: | :--- | :--- |
| `1` | Soft | Bloco colorido comum (1 HP) |
| `2` | Medium | Bloco reforçado (2 HP) |
| `3` | Hard | Bloco blindado (3 HP) |
| `G` | Gold | Bloco indestrutível |
| `X` | Explosive | Bloco TNT — destrói vizinhos em raio 3×3 |

| Power-Up | Efeito |
| :--- | :--- |
| `[E]` Expand | Aumenta a largura da raquete |
| `[S]` Shrink | Diminui a largura da raquete (perigo) |
| `[M]` MultiBall | Gera bolas extras |
| `[W]` Slow | Reduz a velocidade da bola |
| `[L]` Laser | Habilita tiros duplos de laser (`Espaço`) |
| `[F]` FireBall | Bola atravessa blocos destrutíveis |
| `[+]` Extra Life | Concede uma vida extra (até `MAX_LIVES = 5`) |

</details>

---

## 📁 Estrutura do Projeto

```text
terminal-breakout-ansi/
├── BreakoutDOS.lpr                # Ponto de entrada
├── BreakoutDOS.lpi                # Configuração do projeto Lazarus
├── src/
│   ├── Core/                      # GameTypes, GameEvents, GameEventBus, GameWorld, GameEngine
│   ├── Domain/
│   │   ├── Entities/              # Paddle, Ball, Brick, PowerUp, LaserBolt, Particle, FloatingText
│   │   ├── Levels/                # LevelFactory (5 mapas ASCII)
│   │   └── Physics/               # PhysicsEngine (colisão e reflexão)
│   ├── Infrastructure/
│   │   └── Console/               # ConsoleAdapter (ANSI/input), ScreenBuffer (double-buffer)
│   └── Presentation/
│       ├── HUD/                   # GameHUD (painel lateral e recorde)
│       └── States/                # IGameState e 6 estados concretos
├── documentation/                 # Documentação padronizada (en, pt-BR, es, imagens)
├── LICENSE                        # Licença MIT
├── README.md                      # Documentação em inglês (principal)
├── README.pt-BR.md                # Documentação em português (Brasil)
└── README.es.md                   # Documentação em espanhol
```

---

## 📚 Documentação

- [`documentation/pt-BR/setup_guide.md`](documentation/pt-BR/setup_guide.md) — Instruções de build (`lazbuild` e `fpc`) e requisitos de terminal.
- [`documentation/pt-BR/architecture.md`](documentation/pt-BR/architecture.md) — Arquitetura em camadas, State Pattern, Event Bus e constantes.
- [Issues fechadas (#1–#13)](https://github.com/bomrafinha/terminal-breakout-ansi/issues?q=is%3Aissue+is%3Aclosed) — Correções e melhorias arquivadas das rodadas 01–06.

---

## 🤖 Suporte a Agentes de IA e IDEs

- [`AGENTS.md`](AGENTS.md) — Instruções universais para agentes de IA.
- [`GEMINI.md`](GEMINI.md) — Resumo executivo para o Google Antigravity.
- [`.github/copilot-instructions.md`](.github/copilot-instructions.md) — Contexto para GitHub Copilot & VS Code.

---

## 🗺️ Roadmap

- [x] Loop principal a 60 FPS e renderizador ANSI com double-buffering
- [x] 5 fases jogáveis, 5 tipos de blocos e 7 power-ups
- [x] Persistência local de recorde (`breakout_hiscore.dat`)
- [x] Documentação multilíngue (EN / PT-BR / ES) e arquivos de apoio de IA
- [x] GIF de gameplay gravado no terminal em `documentation/images/demo.gif`
- [x] Testes unitários automatizados (`tests/BreakoutTests.lpr`) e CI + Releases Linux/Windows
- [x] Padrão de versionamento: `<anosDoProjeto>.<mêsDoRelease>.<númeroDoRelease>` (ex.: `v1.12.1`)

Veja as [issues abertas](https://github.com/bomrafinha/terminal-breakout-ansi/issues) para a lista completa de melhorias propostas e problemas conhecidos.

---

## 🤝 Como Contribuir

Contribuições são muito bem-vindas!

1. Faça um fork do repositório.
2. Crie uma branch para sua alteração (`git checkout -b feature/minha-feature`).
3. Faça o commit (`git commit -m "feat: adiciona minha feature"`).
4. Envie para sua branch (`git push origin feature/minha-feature`).
5. Abra um Pull Request.

> [!NOTE]
> Utilize labels nas issues (`bug`, `enhancement`, `feature`, `documentation`) e referencie issues resolvidas nos commits (ex.: `Fixes #12`).

---

## 👤 Autoria e Créditos

Desenvolvido por **Rafael Rossa (`@bomrafinha`)**.

<p align="center">
  <a href="https://github.com/bomrafinha"><img src="https://img.shields.io/badge/GitHub-%23121011?style=plastic&logo=github&logoColor=white" alt="GitHub" /></a>
  <a href="https://www.linkedin.com/in/bomrafinha/"><img src="https://img.shields.io/badge/LinkedIn-%230077B5?style=plastic" alt="LinkedIn" /></a>
  <a href="https://www.youtube.com/bomrafinha"><img src="https://img.shields.io/badge/YouTube-%23FF0000?style=plastic&logo=youtube&logoColor=white" alt="YouTube" /></a>
  <a href="https://www.bomrafinha.dev"><img src="https://img.shields.io/badge/Blog-%23000000?style=plastic&logo=blogger&logoColor=white" alt="Blog" /></a>
</p>

---

## 📄 Licença

Distribuído sob a licença MIT. Veja [`LICENSE`](./LICENSE) para mais detalhes.
