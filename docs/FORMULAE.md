# Formula Reference

[← Back to Tap Repository](../README.md)

Usage examples and runtime dependencies for every formula. Install any of them with `brew install AtaCanYmc/tap/<formula>`.

The dependency lines are generated from `Formula/*.rb` by `make sync`.

## forex-pytory

> **Known issue:** the packaged version does not work yet. See [Known Issues](../README.md#known-issues).

`forex-pytory` extracts and normalizes macroeconomic calendar events from ForexFactory, CryptoCraft, EnergyExch, and MetalsMine via a CLI.

```bash
# Verify installation and inspect available commands
forex-scraper --help

# Render color-coded economic calendar table in terminal
forex-scraper --source forex --format table

# Query specific market and historical date
forex-scraper --source crypto --date 2026-05-20 --format table
```

- **Dependencies**: `cryptography`, `numpy`, `python@3.12`
- **Upstream**: [AtaCanYmc/forex-pytory](https://github.com/AtaCanYmc/forex-pytory)

## home-lite-llm

`hlm` is a self-hosted LiteLLM gateway CLI for routing requests across local and cloud AI providers.

```bash
# Verify installation and inspect available commands
hlm help
```

- **Dependencies**: None
- **Upstream**: [AtaCanYmc/home-lite-llm](https://github.com/AtaCanYmc/home-lite-llm)

## izko-gold-price-api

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

- **Dependencies**: `node`, `python@3.14`
- **Upstream**: [AtaCanYmc/izko-gold-price-api](https://github.com/AtaCanYmc/izko-gold-price-api)

## izmir-cli

> **Known issue:** the packaged version does not work yet. See [Known Issues](../README.md#known-issues).

`izmir-cli` queries Izmir Metropolitan Municipality Open Data Portal datasets, transportation schedules, and municipal services via a Node.js CLI.

```bash
# Inspect help and available subcommands
izmir-cli --help
izmir --help

# Query duty pharmacies or search CKAN catalog
izmir get nobetcieczaneler
izmir search otopark --format json
```

- **Dependencies**: `node`
- **Upstream**: [AtaCanYmc/izmir-open-data-js](https://github.com/AtaCanYmc/izmir-open-data-js)

## izmir-data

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

- **Dependencies**: `cryptography`, `libyaml`, `pydantic`, `python@3.14`
- **Upstream**: [AtaCanYmc/izmir-open-data-py](https://github.com/AtaCanYmc/izmir-open-data-py)

## lumina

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

- **Dependencies**: `numpy`, `opencv`, `python@3.12`
- **Upstream**: [AtaCanYmc/lumina](https://github.com/AtaCanYmc/lumina)

## reels-wiki

> **Known issue:** the packaged version does not work yet. See [Known Issues](../README.md#known-issues).

`reels-wiki` turns saved Instagram Reels into atomic Obsidian LLM Wiki notes.

```bash
# Verify installation and inspect available commands
reels-sync --help
```

- **Dependencies**: `python@3.12`
- **Upstream**: [AtaCanYmc/reels-wiki](https://github.com/AtaCanYmc/reels-wiki)

## resmi-gazete-cli

> **Known issue:** the packaged version does not work yet. See [Known Issues](../README.md#known-issues).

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

- **Dependencies**: `cryptography`, `python@3.12`
- **Upstream**: [AtaCanYmc/resmi-gazete-cli](https://github.com/AtaCanYmc/resmi-gazete-cli)

## robo-market-search

> **Known issue:** the packaged version does not work yet. See [Known Issues](../README.md#known-issues).

Robo Market Search queries 6 Turkish electronic component retailers and computes optimized shopping carts.

```bash
# Inspect available options
robo-search --help

# Search for components across supported stores
robo-search "esp32-wroom"

# Search with cart optimization filters
robo-search "raspberry pi 5"
```

- **Dependencies**: `python@3.12`
- **Upstream**: [AtaCanYmc/robo-market-search](https://github.com/AtaCanYmc/robo-market-search)

## rtfs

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

- **Dependencies**: `cryptography`, `libyaml`, `pillow`, `pydantic`, `pymupdf`, `python@3.15`
- **Upstream**: [AtaCanYmc/rtfs](https://github.com/AtaCanYmc/rtfs)

## rubberorca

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
- **Upstream**: [AtaCanYmc/RubberOrca](https://github.com/AtaCanYmc/RubberOrca)

## rubberotter

> **Known issue:** the packaged version does not work yet. See [Known Issues](../README.md#known-issues).

`rubberotter` delivers ATmega32U4 USB HID keystroke and mouse emulation through a CLI and Python SDK over BLE and USB Serial.

```bash
# Verify installation and inspect help
rubberotter --help
otter-cli --help

# Send keystroke sequence via USB Serial
otter-cli type "Hello world" --port /dev/tty.usbmodem1101
```

> Note: The web controller PWA moved to [RubberDeck](https://github.com/AtaCanYmc/RubberDeck).

- **Dependencies**: `python@3.12`
- **Upstream**: [AtaCanYmc/RubberOtter](https://github.com/AtaCanYmc/RubberOtter)

## rxresume

Reactive Resume CLI and API client for managing resumes, cover letters, job applications, and ATS matching.

```bash
# Verify installation and inspect available commands
rxresume --help

# Check Reactive Resume server health and version
rxresume health

# List existing resumes
rxresume resumes list

# Export a resume to PDF, DOCX, Markdown or JSON
rxresume resumes export <resume-id> --format pdf --output cv.pdf
```

- **Dependencies**: `certifi`, `pydantic`, `python@3.14`
- **Upstream**: [AtaCanYmc/reactive-resume-api-client-py](https://github.com/AtaCanYmc/reactive-resume-api-client-py)

## rxresume-js

> **Known issue:** the packaged version does not work yet. See [Known Issues](../README.md#known-issues).

TypeScript SDK and CLI for Reactive Resume v6.1.1.

```bash
# Verify installation and inspect available commands
rxresume --help
```

- **Dependencies**: `node`
- **Upstream**: [AtaCanYmc/reactive-resume-api-client-js](https://github.com/AtaCanYmc/reactive-resume-api-client-js)

## stock-fetcher

Unified copyright-free stock photography search and download CLI across 6 providers (Pexels, Pixabay, Unsplash, Flickr, Wikimedia Commons, and Openverse).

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

- **Dependencies**: `pydantic`, `python@3.14`
- **Upstream**: [AtaCanYmc/stock-fetcher](https://github.com/AtaCanYmc/stock-fetcher)

## yargitay-karar-scraper

CLI for searching Turkish Court of Cassation (Yargıtay) case precedents and pulling clean full text.

```bash
# Search decisions by keyword
yargitay-karar-cli search --kelime "hırsızlık"

# Detailed search with chamber and year filters
yargitay-karar-cli detailed-search --kelime "dolandırıcılık" --daire "11. Ceza Dairesi" --karar-yil "2021"

# Pull full text by decision ID
yargitay-karar-cli detail --id "120109100"
```

- **Dependencies**: `cryptography`, `python@3.12`
- **Upstream**: [AtaCanYmc/yargitay-karar-scraper](https://github.com/AtaCanYmc/yargitay-karar-scraper)
