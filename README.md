# Homebrew Tap for AtaCanYmc

[![CI Status](https://github.com/AtaCanYmc/homebrew-tap/actions/workflows/tests.yml/badge.svg)](https://github.com/AtaCanYmc/homebrew-tap/actions/workflows/tests.yml)
[![Pages Deployment](https://github.com/AtaCanYmc/homebrew-tap/actions/workflows/pages.yml/badge.svg)](https://github.com/AtaCanYmc/homebrew-tap/actions/workflows/pages.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Homebrew formulae for 16 standalone CLI tools and Model Context Protocol (MCP) servers on macOS and Linux, maintained by Ata Can Yaymacı.

```bash
brew tap AtaCanYmc/tap
brew install <formula>
```

**[Browse the catalog](https://atacanymc.github.io/homebrew-tap/)** to search formulae, build one install command for several tools, and generate a Brewfile or MCP client config.

## Table of Contents

- [Catalog](#catalog)
- [Quick Start](#quick-start)
- [Technical FAQ](#technical-faq)
- [Architecture](#architecture)
- [Development](#development)
- [License](#license)

## Catalog

Usage examples and dependencies for each formula are in the [Formula Reference](docs/FORMULAE.md).

### Turkish Public Data

| Formula | Version | What it does | Commands | License | Upstream |
| :--- | :--- | :--- | :--- | :--- | :--- |
| [`izko-gold-price-api`](docs/FORMULAE.md#izko-gold-price-api) | `0.2.1` | Izmir Jewelers Chamber gold prices: CLI, REST API, and MCP server | `izko-gold-price-api`, `izko-gold-price-mcp` | MIT | [Source](https://github.com/AtaCanYmc/izko-gold-price-api) |
| [`izmir-cli`](docs/FORMULAE.md#izmir-cli) | `2.6.1` | Izmir Metropolitan Municipality open data CLI and MCP server (Node.js) | `izmir-cli`, `izmir`, `izmir-mcp` | Apache-2.0 | [Source](https://github.com/AtaCanYmc/izmir-open-data-js) |
| [`izmir-data`](docs/FORMULAE.md#izmir-data) | `0.5.0` | Izmir Metropolitan Municipality open data CLI and MCP server (Python) | `izmir-data`, `izmir-mcp` | Apache-2.0 | [Source](https://github.com/AtaCanYmc/izmir-open-data-py) |
| [`resmi-gazete-cli`](docs/FORMULAE.md#resmi-gazete-cli) | `0.1.5` | Turkish Official Gazette search CLI and MCP server | `resmi-gazete-cli`, `resmi-gazete-mcp` | Apache-2.0 | [Source](https://github.com/AtaCanYmc/resmi-gazete-cli) |
| [`yargitay-karar-scraper`](docs/FORMULAE.md#yargitay-karar-scraper) | `0.1.5` | Turkish Court of Cassation decision search CLI, with an MCP server | `yargitay-karar-cli`, `yargitay-karar-mcp` | Apache-2.0 | [Source](https://github.com/AtaCanYmc/yargitay-karar-scraper) |

### AI and Media

| Formula | Version | What it does | Commands | License | Upstream |
| :--- | :--- | :--- | :--- | :--- | :--- |
| [`home-lite-llm`](docs/FORMULAE.md#home-lite-llm) | `1.3.1` | Self-hosted LiteLLM gateway CLI for local and cloud AI routing | `hlm` | MIT | [Source](https://github.com/AtaCanYmc/home-lite-llm) |
| [`reels-wiki`](docs/FORMULAE.md#reels-wiki) | `0.1.5` | Turn saved Instagram Reels into atomic Obsidian LLM Wiki notes, with an MCP server | `reels-sync`, `reels-wiki-mcp` | MIT | [Source](https://github.com/AtaCanYmc/reels-wiki) |
| [`rtfs`](docs/FORMULAE.md#rtfs) | `0.1.16` | Movie and TV script search CLI, Python SDK, and MCP server | `rtfs` | AGPL-3.0-or-later | [Source](https://github.com/AtaCanYmc/rtfs) |
| [`stock-fetcher`](docs/FORMULAE.md#stock-fetcher) | `0.5.0` | Stock image search and download across six providers | `stock-fetcher` | Apache-2.0 | [Source](https://github.com/AtaCanYmc/stock-fetcher) |

### Hardware and 3D

| Formula | Version | What it does | Commands | License | Upstream |
| :--- | :--- | :--- | :--- | :--- | :--- |
| [`lumina`](docs/FORMULAE.md#lumina) | `1.3.0` | Lithophane and Spiral Betty 3D art generator | `lumina` | MIT | [Source](https://github.com/AtaCanYmc/lumina) |
| [`robo-market-search`](docs/FORMULAE.md#robo-market-search) | `1.16.0` | Electronics part search and cart optimization across Turkish retailers, with an MCP server | `robo-search`, `robo-mcp` | Apache-2.0 | [Source](https://github.com/AtaCanYmc/robo-market-search) |
| [`rubberorca`](docs/FORMULAE.md#rubberorca) | `0.1.4` | ESP32-S3 USB HID CLI, Python SDK, and MCP server over BLE | `rubberorca`, `rubberorca-mcp` | Apache-2.0 | [Source](https://github.com/AtaCanYmc/RubberOrca) |
| [`rubberotter`](docs/FORMULAE.md#rubberotter) | `1.8.0` | ATmega32U4 USB HID CLI and Python SDK over BLE and USB serial | `rubberotter`, `otter-cli` | Apache-2.0 | [Source](https://github.com/AtaCanYmc/RubberOtter) |

### Finance and Career

| Formula | Version | What it does | Commands | License | Upstream |
| :--- | :--- | :--- | :--- | :--- | :--- |
| [`forex-pytory`](docs/FORMULAE.md#forex-pytory) | `0.5.1` | Economic calendar CLI and MCP server across financial markets | `forex-scraper`, `forex-mcp` | Apache-2.0 | [Source](https://github.com/AtaCanYmc/forex-pytory) |
| [`rxresume`](docs/FORMULAE.md#rxresume) | `0.9.0` | Reactive Resume API client and CLI (Python), with an MCP server | `rxresume`, `rxresume-mcp` | MIT | [Source](https://github.com/AtaCanYmc/reactive-resume-api-client-py) |
| [`rxresume-js`](docs/FORMULAE.md#rxresume-js) | `1.4.1` | Reactive Resume SDK and CLI (TypeScript) | `rxresume` | MIT | [Source](https://github.com/AtaCanYmc/reactive-resume-api-client-js) |

## Quick Start

### 1. Tap and Install

```bash
brew tap AtaCanYmc/tap
brew install lumina            # any name from the catalog above
```

Or install without tapping first:

```bash
brew install AtaCanYmc/tap/lumina
```

### 2. Install a Curated Profile

Three `Brewfile` profiles group related formulae. Install one straight from GitHub with `brew bundle`:

```bash
# AI and MCP tooling
curl -fsSL https://raw.githubusercontent.com/AtaCanYmc/homebrew-tap/main/Brewfile.ai-mcp | brew bundle --file=-

# Turkish civic and legal data
curl -fsSL https://raw.githubusercontent.com/AtaCanYmc/homebrew-tap/main/Brewfile.civic-tr | brew bundle --file=-

# USB HID hardware
curl -fsSL https://raw.githubusercontent.com/AtaCanYmc/homebrew-tap/main/Brewfile.hardware | brew bundle --file=-
```

| Profile | Formulae |
| :--- | :--- |
| [`Brewfile.ai-mcp`](Brewfile.ai-mcp) | `home-lite-llm`, `reels-wiki`, `rtfs`, `stock-fetcher`, `robo-market-search`, `rxresume` |
| [`Brewfile.civic-tr`](Brewfile.civic-tr) | `izmir-cli`, `resmi-gazete-cli`, `yargitay-karar-scraper`, `izko-gold-price-api` |
| [`Brewfile.hardware`](Brewfile.hardware) | `rubberorca`, `rubberotter` |

### 3. Add to Your Own Brewfile

```ruby
tap "AtaCanYmc/tap"
brew "lumina"
brew "rtfs"
```

Then run `brew bundle`. The [website](https://atacanymc.github.io/homebrew-tap/) can generate a Brewfile from the formulae you select.

### 4. Connect an MCP Server

These formulae include a stdio MCP server. Add the ones you use to your MCP client's config:

```json
{
  "mcpServers": {
    "izmir-data": { "command": "izmir-mcp" },
    "rtfs": { "command": "rtfs", "args": ["mcp", "--transport", "stdio"] }
  }
}
```

| Formula | MCP command |
| :--- | :--- |
| `forex-pytory` | `forex-mcp` |
| `izko-gold-price-api` | `izko-gold-price-mcp` |
| `izmir-cli` / `izmir-data` | `izmir-mcp` |
| `reels-wiki` (set `REELS_WIKI_VAULT` to your vault path) | `reels-wiki-mcp` |
| `resmi-gazete-cli` | `resmi-gazete-mcp` |
| `robo-market-search` | `robo-mcp` |
| `rtfs` | `rtfs mcp --transport stdio` |
| `rubberorca` | `rubberorca-mcp` |
| `rxresume` | `rxresume-mcp` |
| `yargitay-karar-scraper` | `yargitay-karar-mcp` |

If your client cannot find the command, use its absolute path: run `which <command>` to get it.

### 5. Update or Remove

```bash
brew update && brew upgrade               # all outdated formulae
brew uninstall <formula>
brew untap AtaCanYmc/tap
```

## Technical FAQ

### How do Python formulae manage dependencies?

Each Python tool is built into its own virtual environment in `$(brew --prefix)/Cellar/<formula>/<version>/libexec`, and only its entry points are symlinked into `$(brew --prefix)/bin`. System Python and globally installed packages are never touched. Node tools are installed the same way with `npm` into `libexec`.

### Which formulae cannot be installed together?

Two pairs ship a binary with the same name, so Homebrew refuses to link the second one:

- `izmir-cli` and `izmir-data` both provide `izmir-mcp`.
- `rxresume` (Python) and `rxresume-js` (TypeScript) both provide `rxresume`.

Pick one of each pair, or run `brew unlink <formula>` before switching.

### Can formulae be installed on Linux?

Yes. The formulae run on Linux installations powered by Homebrew on Linux (Linuxbrew). Pull requests build changed formulae on macOS and in an Ubuntu-based Homebrew container.

### How quickly do new upstream releases arrive?

A scheduled `brew bump` run checks every formula daily and opens a pull request when an upstream release appears. Run `brew update && brew upgrade` to pick up merged versions.

## Architecture

Each formula downloads a versioned release archive, checks its SHA-256, installs the tool and its dependencies into a private `libexec` directory, and links only the commands into your `PATH`.

[![Homebrew tap architecture: terminal, tap repository, upstream archives, isolated runtime, and linked commands](docs/architecture.png)](https://atacanymc.github.io/homebrew-tap/architecture.html)

## Development

```bash
make test     # Ruby syntax, site JavaScript, and docs checks
make sync     # update versions, dependencies, and counts in the docs from Formula/*.rb
make style    # Homebrew style rules
make audit    # strict Homebrew audit of the installed tap
```

- [CONTRIBUTING.md](CONTRIBUTING.md): formula standards, branch names, and testing a change locally
- [docs/ROADMAP.md](docs/ROADMAP.md): planned work, in priority order
- [docs/AUTOMATION.md](docs/AUTOMATION.md): GitHub Actions workflows and the release dispatch contract
- [SECURITY.md](SECURITY.md): how to report a vulnerability

## License

The formula definitions are licensed under the [MIT License](LICENSE). Each packaged tool keeps its own license, listed in the [catalog](#catalog).
