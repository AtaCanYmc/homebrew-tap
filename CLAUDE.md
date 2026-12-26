# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A personal Homebrew tap (`AtaCanYmc/tap`). The only "code" is Ruby formula definitions in `Formula/*.rb` (one class per file, class name is the CamelCase of the filename), plus a static showcase site in `docs/` deployed to GitHub Pages. Formulae package the owner's own upstream repos: Python tools (venv/pip or `Language::Python::Virtualenv` with `resource` blocks) and Node tools (npm registry tarball + `std_npm_args`).

## Commands

```bash
make test        # ruby -c on every formula + node --check docs/app.js + docs-check (what CI's docs-sync job runs)
make sync        # rewrite versions/dependencies/counts in README, docs/FORMULAE.md, Formula/README.md, docs/index.html, docs/llms.txt
make style       # brew style Formula/*.rb
make audit       # brew audit --strict --tap=AtaCanYmc/tap (audits the installed tap clone, not this checkout)
make livecheck   # brew livecheck --tap=AtaCanYmc/tap
make social      # re-render docs/social-card.png from scripts/social-card.html (needs Google Chrome)
make diagram     # re-render docs/architecture.png from docs/architecture.html (needs Google Chrome)
```

Single formula:

```bash
brew audit --strict AtaCanYmc/tap/<name>   # Homebrew refuses audit on file paths
brew style --fix ./Formula/<name>.rb
brew install --build-from-source AtaCanYmc/tap/<name>   # builds the installed tap clone, not this checkout
brew test AtaCanYmc/tap/<name>
curl -sL <tarball-url> | shasum -a 256   # sha256 for url bumps
```

## Doc-sync invariant (most common source of CI failures)

`scripts/sync_docs.py --check` (run by `make test`) fails unless every formula name appears in all of `README.md`, `docs/FORMULAE.md`, `Formula/README.md`, `docs/index.html`, and `docs/llms.txt`; stale versions only warn, because bump PRs change `Formula/` first. Adding a formula means touching several places by hand, then running `make sync`:

- `README.md`: row in the matching "Catalog" table
- `docs/FORMULAE.md`: `## <name>` section with usage and a `- **Dependencies**:` line (filled by `make sync`)
- `Formula/README.md`: table row
- `docs/index.html`: a `<article class="formula-card" id="..." data-category="..." data-name="...">` card (with `<h3 class="formula-name">` + `<span class="version-badge">`), and a profile card in the `#brewfile` section if it joins a `Brewfile.*` profile
- `docs/app.js` `MCP_SERVERS` map, if the packaged MCP server answers an `initialize` request (check it: upstream often puts it behind an optional extra the formula doesn't install; the hero's MCP count is synced from it), and `CONFLICTS` if it shares a binary name with another formula
- `docs/llms.txt` (one bullet per formula: name, version in parentheses, description), and the matching `Brewfile.*` category profile (ai-mcp / civic-tr / hardware) where relevant

`scripts/sync_docs.py` is the single source for version syncing (used by `make sync`, `autobump.yml`, and `bump-formula.yml`). It parses the version from `version "..."` or the top-level `url` (`v1.2.3` / `-1.2.3` before `.tar.gz|.tgz|.zip`) and rewrites table cells, `version-badge` spans, llms.txt lines, the "N standalone CLI" counts, the site's `data-stat="formulae"` number, and the bug-report template's formula dropdown. Keep that markup in the shape its regexes expect.

The user's `tap-brewer` skill appends a `## Formulas` table to the README when it can't find its own table header. This README's catalog is the set of "Catalog" tables, so don't keep a second `## Formulas` section if one reappears.

## Automation

See `docs/AUTOMATION.md` for details. In short:

- `bump-formula.yml`: upstream repos send `repository_dispatch` (`bump-formula`, payload `formula`/`version`/`url`/`sha256`); the workflow edits the formula, runs `brew update-python-resources` for Virtualenv formulae, style/audit, and opens a PR.
- `autobump.yml`: daily `brew bump`; on push to `main` touching `Formula/*.rb` it syncs versions into the docs, commits with `[skip ci]`, and dispatches `pages.yml` (a `GITHUB_TOKEN` push triggers no workflows).
- `tests.yml`: `make test` plus `brew test-bot` on macOS and Ubuntu. `test-bot` itself exits 0 when an unbottled formula fails to build or test (`SKIPPED`), so a later step fails the job from its `skipped_or_failed_formulae` output; keep that step. Pull requests build only the changed formulae; the weekly schedule and manual runs build all of them.
- When a formula in the README's "Known Issues" is fixed, remove it there, its ⚠️ in the catalog, its note in `docs/FORMULAE.md`, and its `card-notice` in `docs/index.html`.
- `auto-merge.yml`: auto-approves/merges Dependabot and github-actions PRs.
- `livecheck.yml`: weekly; writes a livecheck table to the job summary.
- The `main` ruleset requires the `tests.yml` jobs by name, so renaming a job or matrix entry means updating the ruleset. `autobump.yml` pushes its docs commit with the `DOCS_SYNC_DEPLOY_KEY` deploy key, which is exempt (`GITHUB_TOKEN` cannot be).
- Binary clashes are declared with `conflicts_with` (`izmir-cli`/`izmir-data` share `izmir-mcp`; `rxresume`/`rxresume-js` share `rxresume`). Keep Brewfile profiles and website snippets from listing both halves of a pair.
- Some formula `url` lines carry a `# x-release-please-version` marker; keep it on that line when editing.

## Conventions (from CONTRIBUTING.md)

- Sources must be versioned release tarballs (GitHub tag archives or PyPI/npm registry), never branch refs.
- Every formula needs a `test do` block that runs offline (e.g. `assert_match` on `--help` output).
- Conventional Commits with the formula as scope: `feat(<name>): add <name> v1.0.0`, `bump(<name>): ...`, `fix(<name>): ...`, `docs: ...`, `ci: ...`.
- Branch names: `feat/<name>`, `bump/<name>-<version>`, `fix/<name>`, `docs/<desc>`.
- `docs/` site styling follows `DESIGN.md` (amber accent, slate dark/light themes, system font stacks, minimal motion).
