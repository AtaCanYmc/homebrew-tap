# Formula Directory

[← Back to Tap Repository](../README.md)

This directory contains Homebrew formula specifications (`.rb`) maintained in this tap.

## Formula Inventory

| File | Formula Name | Version | License | Target Binary |
| :--- | :--- | :--- | :--- | :--- |
| [`forex-pytory.rb`](forex-pytory.rb) | `forex-pytory` | `0.5.1` | Apache-2.0 | `forex-scraper`, `forex-mcp` |
| [`home-lite-llm.rb`](home-lite-llm.rb) | `home-lite-llm` | `1.3.1` | MIT | `hlm` |
| [`izko-gold-price-api.rb`](izko-gold-price-api.rb) | `izko-gold-price-api` | `0.2.1` | MIT | `izko-gold-price-api`, `izko-gold-price-mcp` |
| [`izmir-cli.rb`](izmir-cli.rb) | `izmir-cli` | `2.5.0` | Apache-2.0 | `izmir-cli`, `izmir`, `izmir-mcp` |
| [`izmir-data.rb`](izmir-data.rb) | `izmir-data` | `0.4.1` | Apache-2.0 | `izmir-data`, `izmir-mcp` |
| [`lumina.rb`](lumina.rb) | `lumina` | `1.3.0` | MIT | `lumina` |
| [`reels-wiki.rb`](reels-wiki.rb) | `reels-wiki` | `0.1.5` | MIT | `reels-sync`, `reels-wiki-mcp` |
| [`resmi-gazete-cli.rb`](resmi-gazete-cli.rb) | `resmi-gazete-cli` | `0.1.5` | Apache-2.0 | `resmi-gazete-cli`, `resmi-gazete-mcp` |
| [`robo-market-search.rb`](robo-market-search.rb) | `robo-market-search` | `1.16.0` | Apache-2.0 | `robo-search`, `robo-mcp` |
| [`rtfs.rb`](rtfs.rb) | `rtfs` | `0.1.15` | AGPL-3.0-or-later | `rtfs` |
| [`rubberorca.rb`](rubberorca.rb) | `rubberorca` | `0.1.4` | Apache-2.0 | `rubberorca`, `rubberorca-mcp` |
| [`rubberotter.rb`](rubberotter.rb) | `rubberotter` | `1.8.0` | Apache-2.0 | `rubberotter`, `otter-cli` |
| [`rxresume.rb`](rxresume.rb) | `rxresume` | `0.9.0` | MIT | `rxresume`, `rxresume-mcp` |
| [`rxresume-js.rb`](rxresume-js.rb) | `rxresume-js` | `1.4.0` | MIT | `rxresume` |
| [`stock-fetcher.rb`](stock-fetcher.rb) | `stock-fetcher` | `0.5.0` | Apache-2.0 | `stock-fetcher` |
| [`yargitay-karar-scraper.rb`](yargitay-karar-scraper.rb) | `yargitay-karar-scraper` | `0.1.4` | Apache-2.0 | `yargitay-karar-cli`, `yargitay-karar-mcp` |

## Formula Standards

Each Ruby formula in this directory adheres to the following constraints:

1. **Class Naming**: CamelCase class name matching the filename. For example, `Lumina` for `lumina.rb` and `RoboMarketSearch` for `robo-market-search.rb`.
2. **Virtual Environment Isolation**: Uses `Language::Python::Virtualenv` to encapsulate Python runtime dependencies without polluting the host environment.
3. **Explicit Resources**: Every transitive package is declared with an immutable PyPI source URL and SHA-256 integrity hash.
4. **Offline Test Suite**: The `test` block validates CLI binary presence and help output without requiring network access.

## Verification

To audit or test an individual formula locally:

```bash
# Audit style and Homebrew rules
brew audit --strict AtaCanYmc/tap/<formula-name>

# Execute formula test block
brew test AtaCanYmc/tap/<formula-name>
```
