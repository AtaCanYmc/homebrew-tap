.PHONY: help syntax style audit livecheck js-check docs-check sync diagram social test

help:
	@echo "Targets: test, syntax, docs-check, sync, style, audit, livecheck, js-check, diagram, social"

syntax:
	@for f in Formula/*.rb; do ruby -c "$$f" >/dev/null || exit 1; done
	@echo "Ruby syntax OK for all formulae."

style:
	@brew style Formula/*.rb

audit:
	@brew audit --strict --tap=AtaCanYmc/tap

livecheck:
	@brew livecheck --tap=AtaCanYmc/tap

js-check:
	@command -v node >/dev/null 2>&1 && node --check docs/app.js || true

docs-check:
	@python3 scripts/sync_docs.py --check

sync:
	@python3 scripts/sync_docs.py

social:
	@"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu --hide-scrollbars --screenshot=docs/social-card.png --window-size=1200,630 "file://$(CURDIR)/scripts/social-card.html"

diagram:
	@"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu --hide-scrollbars --screenshot=docs/architecture.png --window-size=1040,560 "file://$(CURDIR)/docs/architecture.html"

test: syntax js-check docs-check
