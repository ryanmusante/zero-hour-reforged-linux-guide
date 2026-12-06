# Changelog

Changes to *Zero Hour Reforged on CachyOS*, newest first. Entry lines take the kernel.org `subsystem: summary phrase` form, written here as `area: summary` with a lowercase area and no trailing period; change entries use the imperative mood, and `history:` lines are notes. Revision labels and dates are those printed in the PDF, except the `repo:` date, which is the packaging date.

## Packaging and review — 2026-12-06 (PDF remains Revision 53)

- repo: condense README and clarify scope, evidence limitations and attachment extraction
- verify: confirm original PDF SHA-256, 35-page count and both embedded attachments
- repo: retain the original PDF and LICENSE byte-for-byte; distribute exactly four files
- history: no Revision 54 PDF was produced; the following items are recommendations, not completed changes

### Outstanding next-edition work (proposed)

- P0 — Recover semantic HTML/CSS, original cover asset and matching renderer; preserve existing tags, table associations, link relationships, bookmarks and attachments.
- P0 — Verify pinned source before compilation, check actual build exit status, protect existing staged builds, and redesign backup, restore and rollback to avoid unintentional overwrites.
- P0 — Distinguish source, syntax, stand-in, historical and actual runtime evidence; test on CachyOS before claiming successful native operation.
- P1 — Resolve duplicated link annotations at source, improve link descriptions and clickable areas, and restore worksheet navigation.
- P1 — Enlarge reference and index typography, reflow contents, improve text extraction and use available whitespace for functional information.
- P1 — Obtain a higher-native-resolution cover crop, preserve attribution and avoid artificial upscaling.
- P1 — Standardize XDG and build paths, harden desktop-entry generation, align checksum file selection, and clarify stable/development update procedures.
- P1 — Add installation checkpoints, expected outcomes, reversible configuration and diagnostic verification; synchronize embedded commands with the guide.
- P2 — Refine tables, running headers, functional vector diagrams, worksheet design, rights metadata and reading pathways without sacrificing accessibility.
- P2 — Revalidate PDF/UA, manually inspect reading order and test command copying, cross-renderer behavior, all links, page geometry and release metadata.
- history: original HTML/CSS and full-resolution photograph were not supplied; independent agents, a fresh veraPDF run and actual gameplay validation were unavailable during review

## Revision 53 — 2026-12-03

PDF: `Zero_Hour_Reforged_Guide.pdf` · 35 pages · SHA-256 `8440987ce42f381fcb264bea595a1dbf4199e28525d409497f03fd39d955f459`

- repo: add README, CHANGELOG and CC BY 4.0 LICENSE for GitHub (2026-12-04)
- verify: recheck tag, launcher and art release on 2026-12-03
- verify: check the status page (ref 8) still shows the eu1 server online
- verify: recheck every v4.5.2 statement against the cited sources at 3248db5
- verify: confirm every repo file linked at 3248db5 exists
- verify: confirm every package in the pacman commands is in Arch's repos
- verify: find 21 of 40 cited repo files unchanged on main at 2f8d3cc
- verify: skip refs 7 and 59 in the final pass (they blocked automated reads)
- verify: parse and run each Konsole block in fish 3.7.0 and bash 5.2
- verify: use stand-ins for sudo, vulkaninfo, ctest, build script and game
- verify: source the build.local.sh line in bash; skip the PowerShell line
- test: note no v4.5.2 or main build was made
- test: note LAN, online and HD art were not exercised
- history: no other change since Revision 52 is recorded in this PDF

## Revision 52 — 2026-12-03

- verify: record refs 7 (server directory) and 59 (KDE source) as answering
- history: superseded the same day; no other change is recorded in this PDF

## Earlier revisions

- test: build and start v4.3.2 on Debian 13 in Revision 47 (date not printed)
- history: earlier revisions are not otherwise recorded in this PDF
