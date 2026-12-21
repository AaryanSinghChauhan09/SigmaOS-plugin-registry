# Changelog

## Unreleased

### Added

- Add CONTRIBUTING.md (2026-12-02, `17a83d5`)
- Add SECURITY.md (2026-12-02, `9a93e46`)
- Add docs directory (2026-12-02, `20c958f`)
- Add CHANGELOG.md (2026-12-02, `36d4383`)
- Add missing component files (2026-11-30, `f8bf6d0`)
- Add Wiki documentation links to README (2026-11-24, `8b97357`)
- Add AGENTS.md and COMPONENT.tomL (2026-11-23, `6fd06e5`)

### Fixed

- restore rexml dropped from Gemfile.lock by dependabot bump (2026-12-15, `ec491eb`)
- require: false on ruby-vips — only vips consumers need libvips (2026-12-08, `04c0ad0`)
- restore ruby-vips gem + patch vulnerable msgpack/net-ssh (2026-12-08, `af74aa0`)
- install libvips-dev for ruby-vips ffi bindings (2026-12-03, `8ab3a69`)
- work around Chrome 158 Storage.clearDataForOrigin rejection (2026-12-02, `ac098bc`)
- restore CHECKSUMS section in Gemfile.lock (2026-12-02, `f40eb79`)
- bump brakeman to latest so --ensure-latest passes (2026-12-02, `fe06b7c`)
- unpin ruby patch version unavailable on ubuntu-26.04 (2026-12-02, `b4d6dc6`)
- Fix readme bullet glyph + enable origin download counting (2026-08-25, `beee44d`)

### Changed

- bump rails to 8.1.4.1 (GHSA fixes) (2026-12-02, `1d64ad1`)
- tools-sigmaos v2.1: dual manifest dep parsing + check command (2026-11-24, `2d8511c`)
- Upgrade tools-sigmaos.sh to v2 with interconnect commands (2026-11-24, `47d24fa`)
- Let a browse client ask for more than 24 plugins, and write down how (2026-08-28, `1204ef3`)
- Answer the public read surfaces as JSON so a browser can live in the desktop (2026-08-28, `c39a0d0`)
- Read the queue arguments column in either shape (2026-08-27, `96a7cdd`)
- Stop AI review from starving preview generation (2026-08-27, `5433a98`)
- Review plugins in chunks — one context window is never enough (2026-08-27, `b2c294f`)
- Serve legacy-map.json — config.json was advertising a 404 (2026-08-27, `a7393cd`)
- Import the legacy marketplace catalog with its lineage intact (2026-08-27, `ee3261e`)
- Render capabilities as a privacy label, not a fingerprint dump (2026-08-27, `0fa8839`)
- Cut the scanner's false positives without loosening what it catches (2026-08-27, `a464dde`)
- Bind the published-state enum in the directory subqueries (2026-08-27, `f42218a`)
- Paginate the plugin directory with stable ordering (2026-08-25, `ff2f255`)
- Polish responsive layout and add repository source icons (2026-08-25, `0b0ed12`)
