# Changelog

## Revision 56 — 6 December 2026

The illustrated edition occupies 19 US Letter pages, including the cover, contents, figures, local test sheet and sources. It covers game v4.5.2 at commit 3248db55c8edbf7a3dc4b9ff9e497d9944f0f451.

### Five-file distribution

The ZIP contains the guide PDF, README, license, changelog and fish backup helper at its root. The PDF and helper retain their audited Revision 56 bytes. The PDF’s Attachments panel contains the command sheet and numbered source index. The license file includes the embedded fonts’ copyright notice and license. [Package contents and verification](README.md)

### Historical comparison

The review compared 41 distinct earlier guide texts spanning 318 PDF pages, then checked the 15-page Revision 55 separately. Repeat packages and two visually identical Revision 54 PDFs count once. The early editable Word guide and a separate 14-page line audit were also examined. Rendered pages distinguished working graphics from captions, table fragments and decorative rules.

| Earlier material | What the comparison showed | Where to find it in Revision 56 |
| --- | --- | --- |
| Early Word guide and audit PDFs | A claim, assessment and confidence table established the guide’s evidence-based approach. Some early releases used launch and mod procedures superseded by later builds. | The compatibility matrix on p. 2 and evidence on p. 19 distinguish release support, upstream reports and local observations. |
| R19 pp. 1 and 5, R34/R36 pp. 1, 5, 8 and 9 | Action and acceptance tables, data layouts, troubleshooting and a one-sheet test record recurred across editions. | The corresponding tables appear on pp. 2, 5–6, 17 and 18. The test sheet has individual result fields and room for error and retest notes. |
| R47 pp. 1, 2, 6 and 10 | A task directory and compatibility matrix led to single-task pages with labelled fish panels and a run record. | Cover shortcuts and linked contents open individual tasks. Commands remain with their expected outcomes. |
| R53 p. 1, alongside R47, R54 and R55 covers | The illustrated cover used a deep petrol field, gold rules, a two-line serif title, a photographic panorama and paired navigation columns. | P. 1 restores that treatment and the photographer credit. The 1,999 × 222 JPEG matches the R53 embedded photograph byte for byte. It prints 6.52 inches wide at 306.6 effective PPI. |
| R53 p. 9 Fig. 1 and R54 p. 11 | The staged read order and independent writable profile were easiest to understand in one diagram. R55 distributed the information across prose and tables. | P. 6, Figure 01. Three read layers sit beside the separate write destination. The adjacent table identifies optional art archives and their load conditions. |
| R53 p. 13 Fig. 2 and R54 p. 17 | R53 contained a proportional day/night timeline. R54 retained its labels after losing the plotted bars. R55 omitted it. | P. 9, Figure 02. The four phase widths use 600, 90, 240 and 60 game seconds. A noon marker distinguishes the match opening from daylight onset. |
| R53 opponent reference and R54 pp. 16–18 | The seven named difficulties were useful numerical reference material. They are configured engine values. | P. 9, Figure 03 is a new zero-based bar chart of the seven presets. Art of Defense has a separate wave-difficulty setting. |
| R53 pp. 12 and 19, R54 pp. 13–16 and 23 | Some settings rows and key combinations became hard to associate in R54. The older art matrix had more detail than the compact edition. | P. 8 has eight options rows and separate keyboard-layout columns with individual keycaps. P. 6 lists archive families, contents and load conditions. |
| R54 pp. 19–21 and 31–36 | LAN and the online directory follow different paths. The staged update sequence and the diagnosis loop need different checks. | Pp. 11–12 distinguish the local ports from the online endpoint. P. 16 preserves the old-build rollback sequence. P. 17, Figure 04 turns the diagnosis loop into two launch tests with explicit branches. |
| R53 p. 30, R54 test record and R55 p. 14 | A dedicated sheet left space for a handwritten result, an error and a retest. | P. 18 provides 24 result fields, build and profile details, and space for error, action and retest notes. |

### Technical corrections

- Checked the historical chart against the game timer. A match opens at noon and reaches its first dusk five game minutes later. At night the fog-clearing radius shrinks by 20%. Weapon range stays the same. Quick Match, Play vs AI, Direct Strike, Apocalypse and Art of Defense lock the classic cycle off. [Sources 89–90, guide p. 9](Zero_Hour_Reforged_Guide.pdf#page=9)
- Verified the seven AI presets from Easy 800 to Insane 4,200. Computer income depends on difficulty, community maps use retail AI, and campaigns retain their scripts. [Sources 91–93 and 97, guide p. 9](Zero_Hour_Reforged_Guide.pdf#page=9)
- Corrected the defaults for Classic/Reforged and Red Alert Style in both the keyboard table and the command companion. Key Grid uses its own scheme while Grid Keys is enabled. [Sources 28, 30 and 95–96, guide p. 8](Zero_Hour_Reforged_Guide.pdf#page=8)
- Added the LAN peer’s **Accept** action before the host starts the game. Online Play vs AI starts a local skirmish with a map, seed and rating supplied by the service. Replay and save switches take filenames within the active profile, with optional extensions. [Sources 26 and 98–99, guide p. 19](Zero_Hour_Reforged_Guide.pdf#page=19)
- Retained the release pin, asset discovery checks, fish commands, peer-scoped LAN firewall rule, isolated backup recovery and old-build rollback from Revision 55.

### Verification

| Check | Result |
| --- | --- |
| Navigation | 19 pages and 19 bookmarks. All chapter links and the four direct figure links land at their intended destinations, including two different positions on p. 9. |
| Artwork and tables | Four labelled vector figures with matching PDF/HTML alternatives, 16 semantic tables, and one historical JPEG. The source JPEG’s SHA-256 is b51e41dbde03f04fa493ea44694ef776f537b84bf1a16be76835930ac542ee78. |
| PDF structure | veraPDF 1.30.4 passed its automated PDF/UA-1 profile with zero failed checks. All six fonts are embedded Unicode subsets. Both attachments matched the full distribution’s source and command files byte for byte. |
| Print and copy | All 19 pages rendered through Poppler and MuPDF. The review covered margins, figure labels, link rectangles, table columns and worksheet space. All 67 printed command lines survived extraction. The 26 printed fish blocks and 14 extra examples passed syntax checks. |
| Editable source | During the publication audit, WeasyPrint 70 rebuilt the HTML edition with both attachments. The resulting 19 page images matched the distributed PDF in a page-by-page rendering comparison. |
| Engine and recovery | Pinned folder-selection and profile tests ran on Debian fixtures. The result was 11 tests, 138 checks and zero failures. The helper backed up and recovered a disposable profile, preserved the original and rejected a corrupt archive. |
| Target-machine checks | The native build stopped at its development dependency check. A complete CachyOS build, hardware rendering, licensed gameplay, HD art, live multiplayer and manual screen-reader use remain unverified. |


## Revision 55 — 6 December 2026

The supplied Revision 54 PDF contained 46 pages. Revision 55 uses 15 US Letter pages, including the contents, worksheet and evidence page. Both editions cover game v4.5.2 at commit `3248db55c8edbf7a3dc4b9ff9e497d9944f0f451`.

### Findings and fixes

| Area | Finding in the supplied edition | Implemented change |
| --- | --- | --- |
| Reading order | The quick start repeated the install procedure, the pin check appeared again after menu installation, and chapters, notes and tables split across pages | Combined the cover and contents. Each subsequent page covers a complete task. The first offline test takes four pages. |
| Release and ownership | Linux packaging scripts could be mistaken for an available binary. Steam wording implied both retail titles needed separate installs | Distinguished the Windows download and native build. Added Steam’s bundled base archives, other storefront layouts and both discovery markers. |
| Compilation | A displayed hash and a prior executable could be mistaken for a successful build | Gated the default build on the full pin, a clean tree and absence of a local build override. The success message also requires successful compilation, an executable and the staged overlay. |
| Data selection | An explicit retail root was presented like a validated, remembered folder choice | Described the automatic search, second chooser and temporary override separately. Added a first-run desktop route for Steam Game Mode. |
| Settings and play | Broken table continuations obscured labels. Several hotkeys ran together. A day/night graphic extracted as joined labels | Used action-based settings rows, separated the shortcuts, and replaced the orphaned graphic with a brief match-rules reference. |
| Profile and logs | A relative XDG value led the examples to a different folder from the engine. Compiler, loose-executable and staged runtime logs were conflated | Matched the engine’s XDG behavior. Placed staged runtime logs under the active profile and compiler output under the build tree. |
| Multiplayer | Firewall examples lacked a preview. A fixed online endpoint and edits to the main KDE entry could outlive the service or build | Added a single-peer, interface-specific allowance with a matching removal command. Online launch now uses a freshly checked project endpoint and a separate optional shortcut. |
| Custom content | The built-in Mods screen, add-on art and external total conversions were easy to confuse | Named supported built-in modes and the clean, separate original-game route for Rise of the Reds. Added per-file checks for transferred art. |
| Recovery | Backup hashes were printed manually. The restore example relied on a confirmation rather than checking that digest itself | Added a fish helper with a unique private directory, fixed archive filename, portable digest manifest, corruption checks and isolated recovery. |
| Updates and removal | Old and new builds share a single KDE menu entry and icons. Invoking the old remover after installing the new build could remove the new entry | Kept the old build and profile available during a side-by-side trial. Documented how to repoint or completely remove the shared entry. |
| Navigation and sources | Overlapping contents links, two index pages, an extended printed source inventory and a worksheet whose notes continued onto another page hindered lookup | Added one contents target per destination, a return link on each following page and one bookmark per page. Put full URLs in the text companion and kept the complete writable worksheet on one page. |
| Future editing | The prior package lacked the editable authoring source and used embedded attachments as the primary way to obtain commands | Supplied self-contained HTML and both text companions beside the PDF. Kept the two text companions embedded as well. |

### Verification

- Checked the Git tag against the full commit and inspected the pinned source. The public project download page listed a Windows launcher. The v4.5.2 release API listed no uploaded binaries.
- Compiled and ran the upstream install-root and user-folder tests together using the pinned C++ sources on Debian. Eleven tests ran 138 checks with zero failures. The chooser and retail folder layouts were fixtures.
- Ran the unmodified Linux build entry point on the audit host. Dependency preflight correctly stopped before compilation. No CachyOS pacman transaction or complete native engine build was run.
- Parsed all 26 printed fish blocks and 14 additional examples using fish 4.0.2. Matched all 67 printed command lines against text extracted by Poppler.
- Exercised the build decision logic on disposable Git repositories. It rejected a wrong pin, tracked changes, untracked content, an ignored local build override and a missing checkout. A failing build with a stale executable did not print success. A stand-in build exercised the successful branch.
- Ran the real upstream menu helper against a temporary stage to check entry creation, switching between versions, shared removal and restoration. Tested the real extractor against two sample disc directory trees and checked the copied marker bytes and missing-base message. No licensed content was used.
- Parsed the UFW preview, apply and delete forms with the UFW 0.36.2 rule parser. No live rules were changed. Fetched the project server directory and checked its host, port and availability fields.
- Tested the backup helper with default, absolute XDG, relative XDG and custom profile locations, path spaces, a legacy lowercase marker and hidden files. Checked permissions, distinct backups, matching contents, independent restored files, recovery after the source disappeared and rejection of unsafe paths, linked entries, a corrupt archive and an invalid manifest.
- Rendered every page with MuPDF and Poppler and inspected the final layouts. Checked all 15 bookmarks, 15 named destinations, 31 internal and 87 external link annotations. All clickable targets matched the HTML and none substantially overlapped. All six font subsets are embedded with Unicode maps.
- Verified the PDF’s two text attachments byte-for-byte against the ZIP companions. The final PDF passed the automated veraPDF 1.30.4 PDF/UA-1 profile with zero failed rules or checks.
- The source index contains 88 entries. The 42 pinned file paths were present in the checkout. The remaining 46 URLs returned HTTP 200 during the audit. Availability can change. The three historical development sources are explicitly marked as outside the release.

**Target-machine checks.** Hardware rendering, audio, licensed gameplay, HD art and live multiplayer need a target installation. Page 14 gives each observed outcome its own field. The accessibility result above covers automated validation; manual assistive-technology evaluation was not performed.

### Earlier editions

The following entries describe the historical edition or packaging pass named in each heading.

## Revision 54 — 6 December 2026

- `design:` Rebuilt cover, semantic layout, title hierarchy, body type (10.5 pt), code (9 pt), references and three-column index. Retained teal, gold and serif/sans/mono identity. Reduced original photo placement to 6.5 inches for 308 native PPI; no upscaling.
- `layout:` Retained six parts and all 17 chapters. Reflowed tables, chapter headers, contents and worksheet; added vector workflow diagrams, path and evidence references.
- `commands:` Required full pinned commit verification; explicit GPU selection; build exit/executable checks; fish pipeline status checks; scoped LAN rules and reversal; safer separate online launch; matched art-hash selections; XDG/custom profile resolution; uniquely named full backups and recovery into an isolated directory; retained old build for rollback.
- `docs:` Distinguished historical observations, upstream reports and runtime evidence. Added preflight diagnostics, installation checkpoints, command identifiers, privacy and preservation guidance, release checks and expanded printable worksheet.
- `accessibility:` Recreated tagged semantic HTML/PDF, linked contents, named destinations, hierarchical bookmarks, table structure and photo alternative text. Independent PDF/UA-1 validation and manual screen-reader review remain outstanding.
- `sources:` Preserved all 76 original external URLs and original Sources.txt bytes. Regenerated Commands.txt from the revised procedure definitions; historical reference observations remain dated.
- `verify:` 46 pages rendered with MuPDF and PDFium. 33 bookmarks; 746 link annotations; 0 exact duplicate annotation coordinate/target matches; no detected out-of-page extracted text, replacement characters or invalid page-number targets. 35 command-reference blocks; 0 unmatched normalized individual command lines in text comparison (a text comparison is not execution or syntax validation).
- `repo:` Four publication files, original LICENSE, updated README and SHA-256. PDF: 1,358,172 bytes; 46 US Letter pages. SHA-256: `4e84810641e70744e2f047c0a14898f582d530a115b448e236cadafca56657f4`.

### Outstanding validation / limitations

The original HTML/CSS and full-resolution photo were not supplied. This edition is a reconstruction from PDF structure and extracted content, not the original source. The installed renderer was WeasyPrint 68.0, not 70.0. Fish, qpdf and veraPDF were unavailable; changed commands, PowerShell, actual CachyOS compilation, gameplay, LAN, online, HD art, native GPU tests and screen-reader behavior were not independently tested. The worksheet remains printable instead of interactive. Some optional diagrams, fine-grained accessibility and reference checks require further review. The prior revision's historical tests are not new runtime evidence. The public archive omits private production intermediates.

---

Changes to *Zero Hour Reforged on CachyOS*, newest first. Entry lines take the kernel.org `subsystem: summary phrase` form, written here as `area: summary` with a lowercase area and no trailing period; change entries use the imperative mood, and `history:` lines are notes. Revision labels and dates are those printed in the PDF, except the `repo:` date, which is the packaging date.

## Earlier packaging-only review of Revision 53 — 6 December 2026

- repo: condense README and clarify scope, evidence limitations and attachment extraction
- verify: confirm original PDF SHA-256, 35-page count and both embedded attachments
- repo: retain the original PDF and LICENSE byte-for-byte; distribute exactly four files
- history: this earlier packaging pass distributed Revision 53; the following items were its proposals for a later rebuild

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
