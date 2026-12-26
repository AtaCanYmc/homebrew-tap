# Roadmap

[← Back to Tap Repository](../README.md)

Planned work for `AtaCanYmc/homebrew-tap`, in priority order. It carries no dates: an item moves up when the one above it is done. Each item states how to tell that it is finished.

## Now: Make CI Trustworthy

Seven formulae were broken on `main` while CI was green, so this comes before new features.

- [ ] **Fail CI when a formula fails.** `brew test-bot` reports a failed build or test of an unbottled formula as `SKIPPED` and still passes. Add a step to `tests.yml` that turns this into a failed job.
  *Done when:* a pull request with a deliberately broken formula goes red on macOS and Linux.
- [ ] **Require green checks before merging.** The `main` ruleset exists but is disabled, and it lists no required checks. [#40](https://github.com/AtaCanYmc/homebrew-tap/pull/40) was merged before its builds finished, which left `reels-wiki` broken on `main`.
  *Done when:* GitHub blocks a merge until `docs-sync` and both `test-bot` jobs pass, and the docs commit that `autobump.yml` pushes to `main` still works.
- [ ] **Build every formula on a schedule.** Pull requests only build the formulae they change, so breakage caused by a new Python, Node, or Homebrew release goes unnoticed. Start with `home-lite-llm`, `lumina`, and `rubberorca`, which the recent repairs did not cover.
  *Done when:* a scheduled run builds and tests all formulae on both systems and reports failures by name.
- [ ] **Stop docs syncs from colliding.** `autobump.yml` pushes to `main` on every formula merge. When two merges land close together, the second push is rejected and the run fails, as happened on 24 December 2026.
  *Done when:* runs queue behind each other, or pull the latest `main` before pushing.

## Next: Faster Installs, Fewer Workarounds

- [ ] **Publish bottles.** Every install compiles from source, and some formulae need Rust to build. CI already uploads bottles as artifacts, but nothing publishes them.
  *Done when:* `brew install` downloads a prebuilt bottle on Apple silicon macOS and x86_64 Linux. This changes how pull requests are merged, because `brew pr-pull` replaces the merge button.
- [ ] **Fix the bugs upstream that formulae work around.** Remove each workaround once a fixed release is packaged.
  - `izmir-open-data-js` and `reactive-resume-api-client-js`: commands do nothing when started through a symlink, which also affects `npm install -g`.
  - `yargitay-karar-scraper`: does not work with `mcp` 2.x, so it needs a version limit or a port.
- [ ] **Move off Python 3.12.** `lumina`, `rubberorca`, and `rubberotter` still use it, while the other Python formulae use 3.14 or 3.15.
  *Done when:* all three build and pass their tests on a newer Python.
- [ ] **Test the remaining MCP servers.** An `initialize` request in the `test do` block catches a server that installs but does not start. `izko-gold-price-api`, `izmir-data`, `rtfs`, and `rubberorca` do not have one yet.
  *Done when:* `brew test` covers every server in the README's MCP table.

## Later

- [ ] **Release dispatch from upstream repositories.** `bump-formula.yml` accepts release events but has no recorded runs. Connect one upstream repository first, then the rest.
- [ ] **One language for descriptions.** Some website cards are in Turkish and others in English. Pick one, or offer both.
- [ ] **Generate catalog entries from one source.** Adding a formula means editing five files by hand. Extend `scripts/sync_docs.py` to write the entries, not only the versions and dependencies.

## Recently Completed

- Repaired nine formulae that did not build, did not start, or shipped an MCP server that failed ([#40](https://github.com/AtaCanYmc/homebrew-tap/pull/40), [#42](https://github.com/AtaCanYmc/homebrew-tap/pull/42)).
- Reworked the website and README, and moved usage examples to the [Formula Reference](FORMULAE.md) ([#39](https://github.com/AtaCanYmc/homebrew-tap/pull/39)).
- Declared Python resources for four formulae that installed unpinned dependencies ([#35](https://github.com/AtaCanYmc/homebrew-tap/pull/35)).
- Moved version and count syncing into one script, checked in CI ([#33](https://github.com/AtaCanYmc/homebrew-tap/pull/33)).

## Suggest a Change

Open an [issue](https://github.com/AtaCanYmc/homebrew-tap/issues) that describes the problem you want solved.
