# Automation & CI/CD Reference

[← Back to Tap Repository](../README.md)

This document describes the automated workflows, local `Makefile` targets, and cross-repository dispatch contracts used to maintain `AtaCanYmc/homebrew-tap`.

## Workflow Overview

| Workflow | Trigger | Purpose | Permissions |
| :--- | :--- | :--- | :--- |
| [`.github/workflows/bump-formula.yml`](../.github/workflows/bump-formula.yml) | `repository_dispatch` (`bump-formula`) | Updates `url` and `sha256`, refreshes Python resources, runs `brew style --fix` and `brew audit --strict`, opens PR | `contents: write`, `pull-requests: write` |
| [`.github/workflows/livecheck.yml`](../.github/workflows/livecheck.yml) | Weekly cron (`0 4 * * 1`), `workflow_dispatch` | Runs `brew livecheck --tap=AtaCanYmc/tap --json` and writes a per-formula table (current, upstream, errors) to the run's job summary | `contents: read` |
| [`.github/workflows/autobump.yml`](../.github/workflows/autobump.yml) | Daily cron (`50 3 * * *`), `workflow_dispatch`, `push` (`Formula/*.rb`) | Runs `brew bump`, syncs formula versions into the docs via `scripts/sync_docs.py`, and dispatches `pages.yml` | `actions: write`, `contents: write`, `pull-requests: write` |
| [`.github/workflows/tests.yml`](../.github/workflows/tests.yml) | `push` (`main`), `pull_request`, weekly cron (`27 5 * * 0`), `workflow_dispatch` | Runs `make test` (`docs-sync` job) and `brew test-bot` on macOS and Ubuntu. Pull requests build the changed formulae; weekly and manual runs build all of them | `contents: read` |
| [`.github/workflows/pages.yml`](../.github/workflows/pages.yml) | `push` (`main` / `docs/`) | Deploys `docs/` to GitHub Pages | `pages: write`, `id-token: write` |

## Reading `brew test-bot` Results

This tap ships no bottles, and `brew test-bot` itself only reports a build or test failure of an unbottled formula as `SKIPPED`, without failing. The **Fail on skipped or failed formulae** step in `tests.yml` reads the list that `test-bot` leaves behind, fails the job, and names the formulae. To find the cause, search the job log for `did not build` or `FAILED`.

The step also fails for formulae that `test-bot` skips on purpose: disabled ones, and ones whose requirements the runner does not meet, such as a macOS-only formula on Linux. The tap has none of these today.

Pull requests opened by `github-actions[bot]` also wait for a maintainer to approve their workflow run. Until then the checks show as `action_required`.

Weekly runs build every formula, because a new Python, Node, or Homebrew release can break one that nobody changed. When a run fails, the error annotation lists the broken formulae. To check them all at any time, start `brew test-bot` from the **Actions** tab.

## Merging to `main`

The `main` ruleset requires a pull request with passing `docs-sync`, `test-bot (macos-26)`, and `test-bot (ubuntu-latest, …)` checks. The required names must match the job names in `tests.yml`: if you change the runner matrix, update the ruleset too, or every pull request will wait for a check that never runs.

Two things are exempt:

- **Repository admins**, because the release workflows of some upstream repositories, such as `rtfs`, push formula bumps straight to `main` with an admin's token. Those bumps are not tested here.
- **Deploy keys**, for the docs commit that `autobump.yml` pushes after a formula changes. It uses the key stored in the `DOCS_SYNC_DEPLOY_KEY` secret. To replace it, add a new deploy key with write access, update the secret, and delete the old key.

## Upstream `repository_dispatch` Contract

Upstream repositories can trigger `bump-formula.yml` on release by sending a `repository_dispatch` event with a fine-grained PAT (`COMMITTER_TOKEN`) scoped to `AtaCanYmc/homebrew-tap`:

```yaml
- name: Notify homebrew-tap
  uses: peter-evans/repository-dispatch@v3
  with:
    token: ${{ secrets.COMMITTER_TOKEN }}
    repository: AtaCanYmc/homebrew-tap
    event-type: bump-formula
    client-payload: |
      {
        "formula": "rtfs",
        "version": "${{ github.ref_name }}",
        "url": "https://github.com/AtaCanYmc/rtfs/archive/refs/tags/${{ github.ref_name }}.tar.gz",
        "sha256": "${{ steps.sha.outputs.sha256 }}"
      }
```

### Execution Flow

0. `bump-formula.yml` rejects the payload unless `formula` names an existing `Formula/<formula>.rb`, `url` is HTTPS, and `sha256` is 64 hex characters.
1. It updates `url` and `sha256` in `Formula/<formula>.rb`.
2. If the formula uses `Language::Python::Virtualenv`, `brew update-python-resources` refreshes PyPI resource blocks.
3. `brew style --fix` and `brew audit --strict` validate the formula.
4. `scripts/sync_docs.py` writes the new version into `README.md`, `Formula/README.md`, `docs/index.html`, and `docs/llms.txt` in the same PR.
5. `peter-evans/create-pull-request@v8` opens a pull request on `main`.
6. Merging into `main` triggers `autobump.yml`, which re-syncs the docs if needed, commits with `[skip ci]`, and dispatches `pages.yml` (which `[skip ci]` would otherwise skip).

## Local `Makefile` Targets

| Target | Command | Description |
| :--- | :--- | :--- |
| `make syntax` | `ruby -c Formula/*.rb` | Validates Ruby syntax for all formulae |
| `make style` | `brew style Formula/*.rb` | Checks Homebrew RuboCop style rules |
| `make audit` | `brew audit --strict --tap=AtaCanYmc/tap` | Runs strict Homebrew audit on the installed tap (Homebrew no longer audits file paths) |
| `make livecheck` | `brew livecheck --tap=AtaCanYmc/tap` | Checks upstream versions against formulae |
| `make js-check` | `node --check docs/app.js` | Validates showcase JavaScript syntax |
| `make social` | Chrome headless screenshot | Renders `scripts/social-card.html` to `docs/social-card.png`, the link preview image |
| `make diagram` | Chrome headless screenshot | Renders `docs/architecture.html` to `docs/architecture.png` |
| `make docs-check` | `python3 scripts/sync_docs.py --check` | Fails if a formula is missing from `README.md`, `Formula/README.md`, `docs/FORMULAE.md`, `docs/index.html` or `docs/llms.txt`; warns on stale versions, dependencies or counts (`--strict` makes those fail too) |
| `make sync` | `python3 scripts/sync_docs.py` | Rewrites versions, dependencies and formula counts in those files, and the formula dropdown in `.github/ISSUE_TEMPLATE/bug_report.yml`, from `Formula/*.rb` |
| `make test` | `syntax` + `js-check` + `docs-check` | What the CI `docs-sync` job runs |

## Formula Bump Guide

### 1. Manual Trigger via GitHub Actions

1. Open the repository **Actions** tab on GitHub.
2. Select **brew bump** (`autobump.yml`) or **Weekly Livecheck** (`livecheck.yml`).
3. Click **Run workflow** on `main` to check upstream releases and open bump PRs.

### 2. Local Bump via Homebrew CLI

```bash
# Check which formulae have newer upstream releases
make livecheck

# Bump a specific formula and open a PR
brew bump-formula-pr --url="<tarball-url>" --sha256="<sha256>" AtaCanYmc/tap/<formula>

# Verify style, strict audit, and doc-sync locally
make style
make audit
make test
```

### 3. Automated Bump via Upstream Release

When an upstream repository emits `repository_dispatch` (`bump-formula`), `bump-formula.yml` updates `Formula/<formula>.rb`, refreshes Python resources if needed, and opens a PR. Once merged into `main`, `autobump.yml` syncs the new version into `README.md`, `Formula/README.md`, and `docs/index.html`.
