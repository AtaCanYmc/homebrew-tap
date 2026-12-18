# Homebrew Tap for AtaCanYmc

[![CI Status](https://github.com/AtaCanYmc/homebrew-tap/actions/workflows/tests.yml/badge.svg)](https://github.com/AtaCanYmc/homebrew-tap/actions/workflows/tests.yml)
[![Pages Deployment](https://github.com/AtaCanYmc/homebrew-tap/actions/workflows/pages.yml/badge.svg)](https://github.com/AtaCanYmc/homebrew-tap/actions/workflows/pages.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Homebrew formulae for 16 standalone CLI tools and Model Context Protocol (MCP) servers on macOS and Linux, maintained by Ata Can Yaymacı.

```bash
brew tap AtaCanYmc/tap
brew install <formula>
```

Searchable catalog, MCP config builder, and Brewfile generator: [atacanymc.github.io/homebrew-tap](https://atacanymc.github.io/homebrew-tap/)

## Table of Contents

- [Architecture](#architecture)
- [Available Formulae](#available-formulae)
- [Quick Start](#quick-start)
  - [1. Tap and Install](#1-tap-and-install)
  - [2. Install a Curated Profile](#2-install-a-curated-profile)
  - [3. Add to Your Own Brewfile](#3-add-to-your-own-brewfile)
  - [4. Connect the MCP Servers](#4-connect-the-mcp-servers)
  - [5. Update or Remove](#5-update-or-remove)
- [Formula Details](#formula-details)
  - [forex-pytory](#forex-pytory)
  - [home-lite-llm](#home-lite-llm)
  - [izko-gold-price-api](#izko-gold-price-api)
  - [izmir-cli](#izmir-cli)
  - [izmir-data](#izmir-data)
  - [lumina](#lumina)
  - [reels-wiki](#reels-wiki)
  - [resmi-gazete-cli](#resmi-gazete-cli)
  - [robo-market-search](#robo-market-search)
  - [rtfs](#rtfs)
  - [rubberorca](#rubberorca)
  - [rubberotter](#rubberotter)
  - [rxresume](#rxresume)
  - [rxresume-js](#rxresume-js)
  - [stock-fetcher](#stock-fetcher)
  - [yargitay-karar-scraper](#yargitay-karar-scraper)
- [Maintenance and Local Testing](#maintenance-and-local-testing)
- [Technical FAQ](#technical-faq)
- [Contributing](#contributing)
- [Security](#security)
- [License](#license)

## Architecture

This repository distributes standalone CLI utilities and Model Context Protocol (MCP) servers packaged using Homebrew formula definitions. Python and Node.js formulae isolate dependencies inside self-contained virtual environments, preventing version conflicts with the host system.

Interactive architecture diagram: [docs/architecture.html](https://atacanymc.github.io/homebrew-tap/architecture.html)

[![Homebrew Tap Architecture](docs/architecture.png)](https://atacanymc.github.io/homebrew-tap/architecture.html)

## Available Formulae

| Formula | Version | Description | Target Binary | License | Source Repository |
| :--- | :--- | :--- | :--- | :--- | :--- |
| [`forex-pytory`](Formula/forex-pytory.rb) | `0.5.0` | Economic calendar scraper CLI and MCP server across financial markets | `forex-scraper`, `forex-mcp` | Apache-2.0 | [AtaCanYmc/forex-pytory](https://github.com/AtaCanYmc/forex-pytory) |
| [`home-lite-llm`](Formula/home-lite-llm.rb) | `1.3.1` | Self-hosted LiteLLM gateway CLI for local and cloud AI routing | `hlm` | MIT | [AtaCanYmc/home-lite-llm](https://github.com/AtaCanYmc/home-lite-llm) |
| [`izko-gold-price-api`](Formula/izko-gold-price-api.rb) | `0.2.0` | Izmir Jewelers Chamber gold and currency rates CLI, REST API, and MCP server | `izko-gold-price-api`, `izko-gold-price-mcp` | MIT | [AtaCanYmc/izko-gold-price-api](https://github.com/AtaCanYmc/izko-gold-price-api) |
| [`izmir-cli`](Formula/izmir-cli.rb) | `2.4.0` | Izmir Buyuksehir Belediyesi Acik Veri Portali CLI Araci | `izmir-cli`, `izmir`, `izmir-mcp` | Apache-2.0 | [AtaCanYmc/izmir-open-data-js](https://github.com/AtaCanYmc/izmir-open-data-js) |
| [`izmir-data`](Formula/izmir-data.rb) | `0.3.1` | Izmir Buyuksehir Belediyesi Acik Veri Portali CLI ve MCP Sunucusu | `izmir-data`, `izmir-mcp` | Apache-2.0 | [AtaCanYmc/izmir-open-data-py](https://github.com/AtaCanYmc/izmir-open-data-py) |
| [`lumina`](Formula/lumina.rb) | `1.3.0` | Lithophane and Spiral Betty 3D Art Generator CLI | `lumina` | MIT | [AtaCanYmc/lumina](https://github.com/AtaCanYmc/lumina) |
| [`reels-wiki`](Formula/reels-wiki.rb) | `0.1.5` | Turn saved Instagram Reels into atomic Obsidian LLM Wiki notes | `reels-sync` | MIT | [AtaCanYmc/reels-wiki](https://github.com/AtaCanYmc/reels-wiki) |
| [`resmi-gazete-cli`](Formula/resmi-gazete-cli.rb) | `0.1.5` | T.C. Resmi Gazete Karar, Kanun ve İlan Scraper, CLI ve MCP Sunucusu | `resmi-gazete-cli`, `resmi-gazete-mcp` | Apache-2.0 | [AtaCanYmc/resmi-gazete-cli](https://github.com/AtaCanYmc/resmi-gazete-cli) |
| [`robo-market-search`](Formula/robo-market-search.rb) | `1.16.0` | Electronics market search and cart optimization CLI | `robo-search` | Apache-2.0 | [AtaCanYmc/robo-market-search](https://github.com/AtaCanYmc/robo-market-search) |
| [`rtfs`](Formula/rtfs.rb) | `0.1.15` | Multi-Source Movie & TV Script CLI, Python SDK, and FastMCP Server | `rtfs` | AGPL-3.0-or-later | [AtaCanYmc/rtfs](https://github.com/AtaCanYmc/rtfs) |
| [`rubberorca`](Formula/rubberorca.rb) | `0.1.4` | ESP32-S3 USB-OTG HID CLI, Python SDK, and stdio MCP server over BLE 5.0 | `rubberorca`, `rubberorca-mcp` | Apache-2.0 | [AtaCanYmc/RubberOrca](https://github.com/AtaCanYmc/RubberOrca) |
| [`rubberotter`](Formula/rubberotter.rb) | `1.8.0` | ATmega32U4 USB HID CLI, Python SDK, and MCP server over BLE and USB Serial | `rubberotter`, `otter-cli` | Apache-2.0 | [AtaCanYmc/RubberOtter](https://github.com/AtaCanYmc/RubberOtter) |
| [`rxresume`](Formula/rxresume.rb) | `0.9.0` | Reactive Resume API client, CLI, and FastMCP server | `rxresume`, `rxresume-mcp` | MIT | [AtaCanYmc/reactive-resume-api-client-py](https://github.com/AtaCanYmc/reactive-resume-api-client-py) |
| [`rxresume-js`](Formula/rxresume-js.rb) | `1.4.0` | TypeScript SDK, CLI, and MCP server for Reactive Resume v6.1.1 | `rxresume` | MIT | [AtaCanYmc/reactive-resume-api-client-js](https://github.com/AtaCanYmc/reactive-resume-api-client-js) |
| [`stock-fetcher`](Formula/stock-fetcher.rb) | `0.5.0` | Unified copyright-free stock image search and download CLI | `stock-fetcher` | Apache-2.0 | [AtaCanYmc/stock-fetcher](https://github.com/AtaCanYmc/stock-fetcher) |
| [`yargitay-karar-scraper`](Formula/yargitay-karar-scraper.rb) | `0.1.4` | Yargıtay Karar Arama CLI ve FastMCP Sunucusu | `yargitay-karar-cli`, `yargitay-karar-mcp` | Apache-2.0 | [AtaCanYmc/yargitay-karar-scraper](https://github.com/AtaCanYmc/yargitay-karar-scraper) |

## Quick Start

### 1. Tap and Install

```bash
brew tap AtaCanYmc/tap
brew install lumina            # any name from the table above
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

### 4. Connect the MCP Servers

These formulae ship an MCP server that speaks stdio. After installing, add the ones you use to your MCP client's config (Claude Desktop, Claude Code, Cursor, and others use this `mcpServers` shape):

```json
{
  "mcpServers": {
    "rtfs": { "command": "rtfs", "args": ["mcp", "--transport", "stdio"] },
    "yargitay-karar-scraper": { "command": "yargitay-karar-mcp" }
  }
}
```

| Formula | MCP command |
| :--- | :--- |
| `forex-pytory` | `forex-mcp` |
| `izko-gold-price-api` | `izko-gold-price-mcp` |
| `izmir-cli` / `izmir-data` | `izmir-mcp` |
| `resmi-gazete-cli` | `resmi-gazete-mcp` |
| `robo-market-search` | `robo-mcp` |
| `rtfs` | `rtfs mcp --transport stdio` |
| `rubberorca` | `rubberorca-mcp` |
| `rxresume` | `rxresume-mcp` |
| `yargitay-karar-scraper` | `yargitay-karar-mcp` |

If your client cannot find the command, use the absolute path from `$(brew --prefix)/bin`.

### 5. Update or Remove

```bash
brew update && brew upgrade               # all outdated formulae
brew uninstall <formula>
brew untap AtaCanYmc/tap
```

## Formula Details

### forex-pytory

`forex-pytory` extracts and normalizes macroeconomic calendar events from ForexFactory, CryptoCraft, EnergyExch, and MetalsMine via CLI and FastMCP server.

```bash
# Verify installation and inspect available commands
forex-scraper --help
forex-mcp --help

# Render color-coded economic calendar table in terminal
forex-scraper --source forex --format table

# Query specific market and historical date
forex-scraper --source crypto --date 2026-05-20 --format table

# Run the FastMCP server for LLM integration
forex-mcp
```

- **Dependencies**: `python@3.12`, `cryptography`, `numpy`
- **Upstream Repository**: [https://github.com/AtaCanYmc/forex-pytory](https://github.com/AtaCanYmc/forex-pytory)

---

### home-lite-llm

`hlm` is a self-hosted LiteLLM gateway CLI for routing requests across local and cloud AI providers.

```bash
# Verify installation and inspect available commands
hlm help
```

- **Dependencies**: None
- **Upstream Repository**: [https://github.com/AtaCanYmc/home-lite-llm](https://github.com/AtaCanYmc/home-lite-llm)

---

### izko-gold-price-api

`izko-gold-price-api` scrapes live gold and currency rates from the Izmir Jewelers Chamber (`izko.org.tr`) using headless Chromium via Playwright, exposing a CLI, Flask REST API, and stdio MCP server.

```bash
# Verify installation and inspect available commands
izko-gold-price-api --help

# Fetch live rates or a single price field
izko-gold-price-api scrape --pretty
izko-gold-price-api scrape --field GramAltin

# Start the Flask REST API server
izko-gold-price-api serve --host 127.0.0.1 --port 5000

# Run the MCP server over stdio
izko-gold-price-mcp
```

- **Dependencies**: `python@3.12`
- **Upstream Repository**: [https://github.com/AtaCanYmc/izko-gold-price-api](https://github.com/AtaCanYmc/izko-gold-price-api)

---

### izmir-cli

`izmir-cli` queries Izmir Metropolitan Municipality Open Data Portal datasets, transportation schedules, and municipal services via Node.js CLI and MCP server.

```bash
# Inspect help and available subcommands
izmir-cli --help
izmir --help

# Query duty pharmacies or search CKAN catalog
izmir get nobetcieczaneler
izmir search otopark --format json

# Start the MCP server over stdio for AI integration
izmir-mcp
```

- **Dependencies**: `node`
- **Upstream Repository**: [https://github.com/AtaCanYmc/izmir-open-data-js](https://github.com/AtaCanYmc/izmir-open-data-js)

---

### izmir-data

`izmir-data` queries Izmir Metropolitan Municipality Open Data Portal datasets and public services via Python CLI and FastMCP server.

```bash
# Inspect help and available commands
izmir-data --help
izmir-mcp --help

# Query on-call pharmacies in Izmir
izmir-data eczaneler

# Start the FastMCP server for AI integration
izmir-mcp
```

- **Dependencies**: `python@3.12`
- **Upstream Repository**: [https://github.com/AtaCanYmc/izmir-open-data-py](https://github.com/AtaCanYmc/izmir-open-data-py)

---

### lumina

Lumina converts 2D raster images into 3D-printable lithophane STL meshes and Spiral Betty raster patterns, and includes a PySide6 desktop GUI (`lumina gui`) and Three.js WebGL 3D backlight viewer (`lumina view`).

```bash
# Verify installation and inspect available commands
lumina --help

# Generate a circular lithophane STL mesh
lumina flat photo.jpg --shape circle --width 120

# Generate a Spiral Betty PNG pattern
lumina spiral portrait.jpg --radius 100 --lines 40

# Launch the PySide6 desktop GUI or WebGL 3D viewer
lumina gui
lumina view model.stl
```

- **Dependencies**: `python@3.12`, `numpy`, `opencv`
- **Upstream Repository**: [https://github.com/AtaCanYmc/lumina](https://github.com/AtaCanYmc/lumina)

---

### reels-wiki

`reels-wiki` turns saved Instagram Reels into atomic Obsidian LLM Wiki notes.

```bash
# Verify installation and inspect available commands
reels-sync --help
```

- **Dependencies**: `python@3.12`
- **Upstream Repository**: [https://github.com/AtaCanYmc/reels-wiki](https://github.com/AtaCanYmc/reels-wiki)

---

### resmi-gazete-cli

`resmi-gazete-cli` extracts and indexes official decisions, laws, and announcements from T.C. Resmi Gazete via CLI and FastMCP server.

```bash
# Verify installation and inspect available commands
resmi-gazete-cli --help
resmi-gazete-mcp --help

# Fetch today's official gazette issue
resmi-gazete-cli daily

# Search decisions and announcements by keyword
resmi-gazete-cli search -k "anapara"

# Run the FastMCP server for LLM integration
resmi-gazete-mcp
```

- **Dependencies**: `python@3.12`, `cryptography`
- **Upstream Repository**: [https://github.com/AtaCanYmc/resmi-gazete-cli](https://github.com/AtaCanYmc/resmi-gazete-cli)

---

### robo-market-search

Robo Market Search queries 6 Turkish electronic component retailers, computes optimized shopping carts, and exposes `robo-mcp`, `robo-bot`, `robo-api`, and a BYOK AI agent.

```bash
# Inspect available options
robo-search --help

# Search for components across supported stores
robo-search "esp32-wroom"

# Search with cart optimization filters
robo-search "raspberry pi 5"
```

- **Dependencies**: `python@3.12`
- **Upstream Repository**: [https://github.com/AtaCanYmc/robo-market-search](https://github.com/AtaCanYmc/robo-market-search)

---

### rtfs

`rtfs` searches, fetches, parses, and exports movie and TV screenplays (including `view`, `breakdown`, `--ocr`, and Turkish profile support) into a structured AST and exposes a progressive-disclosure FastMCP server.

```bash
# Verify installation and inspect available commands
rtfs --help

# Search across screenplay providers
rtfs search "The Matrix"

# Export screenplay to Fountain or JSON
rtfs get "The Matrix" --format fountain --output matrix.fountain

# Display scene and speaking character analytics
rtfs stats "The Matrix"

# Start the FastMCP server via stdio
rtfs mcp --transport stdio
```

- **Dependencies**: `python@3.12`
- **Upstream Repository**: [https://github.com/AtaCanYmc/rtfs](https://github.com/AtaCanYmc/rtfs)

---

### rubberorca

`rubberorca` provides ESP32-S3 USB-OTG HID control, Python SDK, and stdio MCP server over Bluetooth Low Energy (BLE 5.0).

```bash
# Verify installation and inspect available commands
rubberorca --help
rubberorca-mcp --help

# Scan and connect to nearby ESP32-S3 BLE HID devices
rubberorca scan
rubberorca connect --name "RubberOrca-HID"

# Start the stdio MCP server for agentic automation
rubberorca-mcp
```

- **Dependencies**: `python@3.12`
- **Upstream Repository**: [https://github.com/AtaCanYmc/RubberOrca](https://github.com/AtaCanYmc/RubberOrca)

---

### rubberotter

`rubberotter` delivers ATmega32U4 USB HID keystroke injection and mouse emulation CLI, Python SDK, and MCP server over BLE and USB Serial.

```bash
# Verify installation and inspect help
rubberotter --help
otter-cli --help

# Send keystroke sequence via USB Serial
otter-cli type "Hello world" --port /dev/tty.usbmodem1101
```

> Note: The web controller PWA moved to [RubberDeck](https://github.com/AtaCanYmc/RubberDeck).

- **Dependencies**: `python@3.12`
- **Upstream Repository**: [https://github.com/AtaCanYmc/RubberOtter](https://github.com/AtaCanYmc/RubberOtter)

---

### rxresume

Reactive Resume CLI, API client, and FastMCP server for managing resumes, cover letters, job applications, and ATS matching.

```bash
# Verify installation and inspect available commands
rxresume --help
rxresume-mcp --help

# Check Reactive Resume server health and version
rxresume health

# List existing resumes
rxresume resumes list

# Export a resume to PDF, DOCX, Markdown or JSON
rxresume resumes export <resume-id> --format pdf --output cv.pdf

# Run the FastMCP server for LLM integration via stdio or SSE
rxresume mcp --transport stdio
rxresume mcp --transport sse --port 8000
```

- **Dependencies**: `python@3.14`, `pydantic`, `certifi`
- **Upstream Repository**: [https://github.com/AtaCanYmc/reactive-resume-api-client-py](https://github.com/AtaCanYmc/reactive-resume-api-client-py)

---

### rxresume-js

TypeScript SDK, CLI, and MCP server for Reactive Resume v6.1.1.

```bash
# Verify installation and inspect available commands
rxresume --help
```

- **Dependencies**: `node`
- **Upstream Repository**: [https://github.com/AtaCanYmc/reactive-resume-api-client-js](https://github.com/AtaCanYmc/reactive-resume-api-client-js)

---

### stock-fetcher

Unified copyright-free stock photography search and download CLI and MCP server across 6 providers (Pexels, Pixabay, Unsplash, Flickr, Wikimedia Commons, and Openverse).

```bash
# Display help and available commands
stock-fetcher --help

# Search across all supported providers simultaneously
stock-fetcher find "cyberpunk neon city" --limit 3

# Search Flickr without API credentials and pipe original URLs
stock-fetcher search flickr "classic aircraft" -l 2 -f urls

# Download retrieved images directly to disk
stock-fetcher search flickr "alpine lake" -l 3 -d -o ./downloads
```

- **Dependencies**: `python@3.12`
- **Upstream Repository**: [https://github.com/AtaCanYmc/stock-fetcher](https://github.com/AtaCanYmc/stock-fetcher)

---

### yargitay-karar-scraper

Yargıtay Karar Arama CLI and FastMCP server for querying case precedents and pulling clean full text.

```bash
# Search decisions by keyword
yargitay-karar-cli search --kelime "hırsızlık"

# Detailed search with chamber and year filters
yargitay-karar-cli detailed-search --kelime "dolandırıcılık" --daire "11. Ceza Dairesi" --karar-yil "2021"

# Pull full text by decision ID
yargitay-karar-cli detail --id "120109100"

# Run the FastMCP server for LLM integration
yargitay-karar-mcp
```

- **Dependencies**: `python@3.12`, `cryptography`
- **Upstream Repository**: [https://github.com/AtaCanYmc/yargitay-karar-scraper](https://github.com/AtaCanYmc/yargitay-karar-scraper)

## Maintenance and Local Testing

When contributing or verifying formulae locally, run the `Makefile` checks or Homebrew's verification suite:

```bash
# Run Ruby syntax and doc-sync checks
make test

# Rewrite versions and formula counts in README, Formula/README.md and the website from Formula/*.rb
make sync

# Run Homebrew strict audit across the installed tap
make audit
```

Automated CI workflows in `.github/workflows/` (full reference: [docs/AUTOMATION.md](docs/AUTOMATION.md)):

- `bump-formula.yml`: Handles `repository_dispatch` (`bump-formula`) events to update formula URLs, SHA-256 hashes, and Python resources, then opens a PR.
- `livecheck.yml`: Runs `brew livecheck` weekly (and via `workflow_dispatch`) to detect upstream releases.
- `autobump.yml`: Runs `brew bump`, syncs formula versions across `README.md`, `Formula/README.md`, `docs/index.html`, and `docs/llms.txt` with `scripts/sync_docs.py`, then redeploys the website.
- `tests.yml`: Runs `make test` (`docs-sync`) and `brew test-bot` on macOS and Linux.

```bash
# 1. Audit formula syntax and Homebrew style guidelines
brew audit --strict AtaCanYmc/tap/<formula-name>

# 2. Run formula integration tests
brew test AtaCanYmc/tap/<formula-name>

# 3. Test clean build from source
brew install --build-from-source AtaCanYmc/tap/<formula-name>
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

Yes. The formulae run on Linux installations powered by Homebrew on Linux (Linuxbrew). Continuous integration verifies builds against both macOS runners and official Ubuntu-based Homebrew containers.

### How quickly do new upstream releases arrive?

A scheduled `brew bump` run checks every formula daily and opens a pull request when an upstream release appears; most upstream repositories also trigger an immediate bump on release. Run `brew update && brew upgrade` to pick up merged versions.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for branch naming conventions, pull request standards, and formula authoring guidelines.

## Security

See [SECURITY.md](SECURITY.md) for our vulnerability disclosure policy and response timeline.

## License

This tap repository and its formula definitions are licensed under the MIT License. See [LICENSE](LICENSE) for details. Bundled upstream tools maintain their respective open-source licenses as noted in the [Available Formulae](#available-formulae) table.
