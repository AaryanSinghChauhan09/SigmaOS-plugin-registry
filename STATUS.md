# SigmaOS-plugin-registry — Status, Connections & AI Agent Development Rules

> **Last Inspected:** 2026-12-08 | **Component ID:** `sigmaos-plugin-registry` | **License:** `GPL-3.0-or-later`

## 1. Current Working Status

- **Description:** Plugin registry — hosted plugin catalog and metadata service (Rails app with conformance test corpus)
- **Working State:** **Implemented (Tests Missing/Unverified)**
- **Component Metadata:** Name `plugin-registry` · Version `0.1.0` · Kind `component` · Category `sigmaos`
- **Declared Maturity:** `Unspecified` | **Active Registry (`COMPONENTS-ACTIVE.toml`):** No
- **Test Evidence:** Inline unit tests in src/
- **Next Milestone:** Tracked under `## What's next` below
- **Primary Language & Build:** `Shell / Config` (`Dockerfile`)
- **Codebase Footprint:** 16 source file(s), 1444 non-empty LOC, 0 dedicated test file(s), Unit/Inline Tests: No
- **CI Workflows:** `ci.yml`
- **Git State:** Branch `main` · Remote `https://github.com/AaryanSinghChauhan09/SigmaOS-plugin-registry.git` · Last Commit: `04c0ad0 (2026-12-08) fix(ci): require: false on ruby-vips — only vips consumers need libvips` · Dirty Paths: 2

## 2. Connection Status (SigmaOS Fleet Interconnectivity)

- **Provides:** None declared
- **Consolidation / Suite Status:** Standalone (not part of a consolidated suite in `CONSOLIDATION.toml`)
- **Fleet Control Plane (`SigmaOS`):** `tools-sigmaos.sh` Present · `AGENTS.md` Present · `COMPONENTS.toml` Registered
- **GitHub Wiki Staging (`wiki/`):** Present & Clean
- **Reverse Dependents (0):** None
- **Declared Dependencies (1, 0 unresolved):**
- `SigmaOS-system` -> Resolved to sibling `SigmaOS-system` (Maturity: `Implemented`, LOC: 535)

## 3. AI Agent Rules for Future Development

### 3.1 Core SigmaOS Engineering Rules (Mandatory)

- **No Demo & No Stub:** Every scaffold or placeholder must be upgraded to real, tested, production-ready code. Never leave `todo!()`, `unimplemented!()`, or dummy outputs.
- **SigmaOS Identity Only:** Shipped code, comments, UI strings, and docs must carry SigmaOS identity only — never reference upstream/external project names in shipped code or UI.
- **Verification Gate:** Before marking any change done:
  - Run `bash -n` on every shell script and enforce `set -euo pipefail`.
- **Testing Standard (AAA + FIRST):** Write Fast, Isolated, Repeatable, Self-Validating, Timely tests using Arrange-Act-Assert, including deterministic failure-path tests.
- **Security & Git Hygiene:** Single `main` branch (feature branches only for tested work, merged after tests pass). Never commit secrets/keys/tokens; use env vars or SigmaOS secret manager. Maintain `GPL-3.0-or-later` licensing and SOLID/DRY/KISS/YAGNI principles.
- **Registry Sync:** Keep `COMPONENT.toml` truthful and run `make verify` in `SigmaOS` when changing `[contract]` `provides` or `depends_on`.

### 3.2 Domain-Specific Rules (Developer Tools, CLI, VCS, Testing & Documentation)

Architectural and reliability patterns inspired by mature open-source components in this domain:

- **Comparable Open-Source Inspirations:** ripgrep & fd (parallel traversal & zero-alloc streaming); git & Jujutsu (content-addressed history & clean CLI UX); cargo-nextest & git-cliff (structured test/changelog automation).

- Provide fast startup, deterministic exit codes, and both human-readable and `--json` machine-readable output.
- Stream large files/directories incrementally without loading unbounded buffers into RAM.
- Follow Unix composability: read stdin/write stdout cleanly, errors to stderr, no unexpected side effects.
- Test CLI flag parsing, invalid arguments, and non-zero exit codes using AAA unit/integration tests.

## 4. Future Development Plan (Open-Source Inspired Roadmap)

### 4.1 Immediate Actions (Stabilize & Verify)

- [ ] Add AAA + FIRST unit and failure-path tests so working state advances to `Implemented & Tested`.

### 4.2 Architecture & Feature Roadmap (Developer Tools, CLI, VCS, Testing & Documentation)

1. Standardize `--json` + human CLI output, deterministic exit codes, and streaming zero-alloc I/O (ripgrep/git-cliff pattern).
2. Add comprehensive CLI integration tests covering invalid flags, stdin/stdout pipes, and non-zero failure paths.
3. Publish shell completions, manpages, and clean `wiki/` documentation.

<!-- sigmaos-whats-next:begin -->

## What's next

- **Declared maturity:** `Implemented`
- **Test evidence:** GitHub Actions CI workflow present
- Harden edge cases, extend differential tests against the reference behavior, and wire the component into the ISO image / dependent suites.
- Agent entry points: `AGENTS.md` (rules), `STATUS.md` (current state + fleet connections), `COMPONENT.toml` (contract), `wiki/` (full docs).

<!-- sigmaos-whats-next:end -->
