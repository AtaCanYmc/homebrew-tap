#!/usr/bin/env python3
"""Keep formula names, versions, dependencies and counts in the docs in step with Formula/*.rb.

Also regenerates the formula dropdown in .github/ISSUE_TEMPLATE/bug_report.yml.

  python3 scripts/sync_docs.py          rewrite the docs in place
  python3 scripts/sync_docs.py --check  change nothing; exit 1 if a formula is missing from a doc,
                                        warn (exit 0) if versions or counts are stale
  python3 scripts/sync_docs.py --check --strict  also exit 1 on stale versions or counts

Stale versions only warn by default because bump PRs (brew bump, bump-formula.yml) change
Formula/*.rb first and autobump.yml syncs the docs once the bump lands on main.
"""

import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS = ("README.md", "docs/FORMULAE.md", "Formula/README.md", "docs/index.html", "docs/llms.txt")
BUG_TEMPLATE = ".github/ISSUE_TEMPLATE/bug_report.yml"


def formula_versions():
    versions = {}
    paths = glob.glob(os.path.join(ROOT, "Formula", "*.rb"))
    for path in sorted(paths, key=lambda p: os.path.basename(p)[:-3]):
        name = os.path.basename(path)[:-3]
        text = open(path, encoding="utf-8").read()
        m = re.search(r'^\s*version\s+"([^"]+)"', text, re.M)
        if not m:
            m = re.search(r'^\s*url\s+"[^"]*?(?:v|-)(\d+(?:\.\d+)+)\.(?:tar\.gz|tgz|zip)"', text, re.M)
        versions[name] = m.group(1) if m else None
    return versions


def runtime_dependencies(name):
    """Top-level depends_on names, without build-only or platform-specific ones."""
    text = open(os.path.join(ROOT, "Formula", f"{name}.rb"), encoding="utf-8").read()
    return re.findall(r'^  depends_on "([^"]+)"$', text, re.M)


def sync_reference(content, versions):
    for name in versions:
        deps = ", ".join(f"`{dep}`" for dep in runtime_dependencies(name)) or "None"
        content = re.sub(
            rf"(^## {re.escape(name)}\n(?:(?!## ).*\n)*?- \*\*Dependencies\*\*: ).*",
            lambda m: m.group(1) + deps,
            content,
            flags=re.M,
        )
    return content


def sync_card_dependencies(content, name):
    items = "".join(f'                <li class="dep-item">{dep}</li>\n' for dep in runtime_dependencies(name))
    return re.sub(
        rf'(data-name="{re.escape(name)}"(?:(?!</article>).)*?<ul class="dep-list">\n).*?( *</ul>)',
        lambda m: m.group(1) + items + m.group(2),
        content,
        flags=re.S,
    )


def sync_markdown_table(content, versions):
    for name, ver in versions.items():
        if ver:
            content = re.sub(
                rf'(\|\s*\[`{re.escape(name)}(?:\.rb)?`\]\([^)]+\)\s*\|\s*(?:`{re.escape(name)}`\s*\|\s*)?`)[^`]+(`)',
                rf"\g<1>{ver}\g<2>",
                content,
            )
    return re.sub(r"\b\d+( standalone CLI)", rf"{len(versions)}\g<1>", content)


def sync_html(content, versions):
    for name in versions:
        content = sync_card_dependencies(content, name)
    for name, ver in versions.items():
        if ver:
            content = re.sub(
                rf'(<h3 class="formula-name">{re.escape(name)}</h3>\s*<span class="version-badge">)v?[^<]+(</span>)',
                rf"\g<1>v{ver}\g<2>",
                content,
            )
    content = re.sub(r'(data-stat="formulae">)\d+(<)', rf"\g<1>{len(versions)}\g<2>", content)
    app_js = open(os.path.join(ROOT, "docs", "app.js"), encoding="utf-8").read()
    servers = re.search(r"const MCP_SERVERS = \{(.*?)\n  \};", app_js, re.S)
    if servers:
        mcp_count = len(re.findall(r"^\s*'[a-z0-9-]+':", servers.group(1), re.M))
        content = re.sub(r'(data-stat="mcp">)\d+(<)', rf"\g<1>{mcp_count}\g<2>", content)
    return re.sub(r"\b\d+( standalone CLI)", rf"{len(versions)}\g<1>", content)


def sync_bug_template(content, versions):
    """Regenerate the "Affected Formula" dropdown options from Formula/*.rb."""
    options = "".join(f"        - {name}\n" for name in versions) + "        - other / tap infrastructure\n"
    return re.sub(
        r"(    id: formula\n(?:.*\n)*?      options:\n)(?:        - .*\n)+",
        lambda m: m.group(1) + options,
        content,
    )


def sync_llms(content, versions):
    for name, ver in versions.items():
        if ver:
            content = re.sub(rf"(^- `{re.escape(name)}` \()[^)]+(\):)", rf"\g<1>{ver}\g<2>", content, flags=re.M)
    return re.sub(r"\b\d+( standalone CLI)", rf"{len(versions)}\g<1>", content)


SYNCERS = {
    "README.md": sync_markdown_table,
    "docs/FORMULAE.md": sync_reference,
    "Formula/README.md": sync_markdown_table,
    "docs/index.html": sync_html,
    "docs/llms.txt": sync_llms,
}


def main():
    check = "--check" in sys.argv[1:]
    strict = "--strict" in sys.argv[1:]
    versions = formula_versions()
    stale = []
    problems = [f"Formula/{n}.rb: cannot read a version from url or version" for n, v in versions.items() if not v]

    for doc in DOCS:
        path = os.path.join(ROOT, doc)
        old = open(path, encoding="utf-8").read()
        missing = [n for n in versions if n not in old]
        problems += [f"{doc}: formula {n} is not listed" for n in missing]
        new = SYNCERS[doc](old, versions)
        if new != old:
            if check:
                stale.append(f"{doc}: versions, dependencies or formula count out of date (run: make sync)")
            else:
                open(path, "w", encoding="utf-8").write(new)
                print(f"updated {doc}")

    path = os.path.join(ROOT, BUG_TEMPLATE)
    old = open(path, encoding="utf-8").read()
    new = sync_bug_template(old, versions)
    if new != old:
        if check:
            stale.append(f"{BUG_TEMPLATE}: formula dropdown out of date (run: make sync)")
        else:
            open(path, "w", encoding="utf-8").write(new)
            print(f"updated {BUG_TEMPLATE}")

    if strict:
        problems += stale
    else:
        prefix = "::warning::" if os.environ.get("GITHUB_ACTIONS") else "warning: "
        for line in stale:
            print(prefix + line, file=sys.stderr)

    if problems:
        print("\n".join(problems), file=sys.stderr)
        sys.exit(1)
    state = "listed, some versions stale," if stale else "listed with current versions"
    print(f"All {len(versions)} formulae {state} in {', '.join(DOCS)}.")


if __name__ == "__main__":
    main()
