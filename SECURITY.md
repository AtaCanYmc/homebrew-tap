# Security Policy

## Supported Versions

Only the formula definitions on the `main` branch are supported. Each formula tracks the latest upstream release; fixes are delivered by bumping the formula, not by patching older versions.

| Component | Supported | How fixes ship |
| :--- | :--- | :--- |
| Every formula in [`Formula/`](Formula/) | The version currently on `main` | Formula bump PR (automated via `brew bump` or upstream `repository_dispatch`) |
| Tap infrastructure (GitHub Actions, `scripts/`, website) | `main` | Direct fix on `main` |

Vulnerabilities in a tool's own code belong in that tool's upstream repository, linked from the [formulae table](README.md#available-formulae). Report here when the problem is in the packaging: a wrong checksum, an unpinned or substituted dependency, an unsafe install step, or a workflow weakness.

## Reporting a Vulnerability

If you discover a security vulnerability or package integrity defect in any formula in this tap, do not open a public issue.

Please report the issue via one of the following private channels:

1. **GitHub Security Advisory**: Submit a private report through [GitHub Security Advisories](https://github.com/AtaCanYmc/homebrew-tap/security/advisories/new).
2. **Direct Maintainer Contact**: Email the maintainer directly at `atacanymc@gmail.com` with the subject line `[SECURITY] Homebrew Tap Vulnerability Report`.

### Required Information

When submitting a report, include:

- Name of the affected formula and version.
- Step-by-step reproduction instructions or proof of concept.
- Assessment of impact (e.g. arbitrary code execution, untrusted binary substitution, malicious dependency).

### Response SLA

- **Initial Response**: Within 48 hours of receipt.
- **Triage and Status Update**: Within 5 business days.
- **Disclosure Policy**: Coordinated disclosure after a fix has been verified and released to the `main` branch.
