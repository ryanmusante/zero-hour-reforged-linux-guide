# Changelog

This guide follows [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/). It uses numbered guide revisions and ISO dates. Game tags such as `v4.5.2` identify the upstream software. The [audit records](#audit-records) document the evidence for each edition.

## Unreleased

## Revision 57 - 2026-12-06

The guide covers game `v4.5.2` at commit `3248db55c8edbf7a3dc4b9ff9e497d9944f0f451`. The ZIP contains exactly **5 files** at its root — `Zero_Hour_Reforged_Guide.pdf`, `README.md`, `LICENSE`, `CHANGELOG.md` and `profile-backup.fish`. [Package contents](README.md#package-contents)

### Added

- Added a check for optional art already present in the staged overlay. The native build can fetch publisher-listed packs. Staged links can depend on the original checkout, so the update procedure checks their targets before retiring the old build.
- Accepted map-only, replay-only and hotkey-only profiles when the files match the game’s layouts. A save-only profile remains supported.
- Documented the custom-map folder rule with `Maps/Arena/Arena.map` and clarified which skirmish maps use their own player scripts. [Custom content, p. 13](Zero_Hour_Reforged_Guide.pdf#page=13)

### Changed

- Recorded subsecond modification times and Linux `user.*` extended attributes in new profile backups. The helper still restores earlier archives. It reports tar extraction diagnostics and identifies the recovered copy for inspection.
- Gave PDF links readable descriptions and removed recurring decorative headers and folios from the logical reading order. The clickable contents controls stay available. [PDF and command checks](#revision-57-verification)

### Fixed

- Corrected how to find existing saves when a launcher uses a relative `ZH_USER_DATA_DIR`. The game can resolve that name under a different directory once startup changes to the retail root. [Active profile, p. 10](Zero_Hour_Reforged_Guide.pdf#page=10)
- Guarded KDE shortcut installation and removal against a relative `XDG_DATA_HOME`. This keeps the menu helper from using a directory relative to the terminal. [Update and rollback, p. 16](Zero_Hour_Reforged_Guide.pdf#page=16)
- Updated the test worksheet so either a direct byte comparison or a matching digest can record a successful HD-art transfer.

## Revision 56 - 2026-12-06

Game `v4.5.2`, commit `3248db55c8edbf7a3dc4b9ff9e497d9944f0f451`. The Revision 56 ZIP contained exactly **5 files** at its root — `Zero_Hour_Reforged_Guide.pdf`, `README.md`, `LICENSE`, `CHANGELOG.md` and `profile-backup.fish`. [Package contents](README.md#package-contents)

### Added

- Added a chart of the seven AI difficulty presets on page 9 and a startup decision tree on page 17. Each figure has a direct contents link and a text alternative.
- Added a reading route by page range, release digest checks, and examples for locating, backing up and recovering an active profile to the README.

### Changed

- Expanded Revision 55 from 15 to 19 pages. Restored the illustrated cover, the file-loading diagram on page 6 and the day/night timeline on page 9. The worksheet on page 18 provides 24 result fields and space for a retest. [Edition comparison](#edition-comparison)
- Combined the Noto copyright notice and SIL Open Font License with the guide license in `LICENSE`. Its opening note identifies which works each license covers.
- Grouped the release history by type of change. Detailed comparisons, validation results and dated review proposals are available in the [audit records](#audit-records).

### Removed

- Removed the standalone `Commands.txt` and `Sources.txt` from the ten-file package. Both remain in the PDF’s Attachments panel.
- Removed the separate `FONT-LICENSE.txt` after incorporating its contents into `LICENSE`.
- Removed the package-level `SHA256SUMS` and editable `Guide.html`. The README contains release digests. Each profile backup still creates its own `SHA256SUMS`.

### Fixed

- Corrected the timing and effect of night. A match opens at noon and reaches its first dusk five game minutes later. At night the fog-clearing radius shrinks by 20% and weapon range stays the same. Quick Match, Play vs AI, Direct Strike, Apocalypse and Art of Defense lock the classic cycle off. [Guide p. 9, sources 89–90](Zero_Hour_Reforged_Guide.pdf#page=9)
- Clarified the seven AI presets from Easy (800) to Insane (4,200). Computer income depends on difficulty and campaigns retain their scripts. Revision 57 clarifies the exception for maps with their own player scripts. [Guide p. 9, sources 91–93 and 97](Zero_Hour_Reforged_Guide.pdf#page=9)
- Corrected the keyboard table and command sheet against the implemented controls. Classic and Key Grid have no production tabs. Reforged uses Ctrl+Q/W/E. Red Alert Style uses Q/W/E/R. The native Hotkeys panel offers Change, Clear and Default. The guide identifies the per-layout files for transferring bindings. [Guide p. 8](Zero_Hour_Reforged_Guide.pdf#page=8)
- Added the LAN peer’s **Accept** action before the host starts the game. [Guide p. 11, source 99](Zero_Hour_Reforged_Guide.pdf#page=11)
- Distinguished solo Play vs AI, which runs locally with a service-selected map, seed and opponent near the player’s Bot ELO, from relay-based Team vs AI, which uses a separate team rating. [Guide p. 12, source 98](Zero_Hour_Reforged_Guide.pdf#page=12)
- Clarified that the replay and save switches accept filenames within the active profile, with optional extensions. [Guide p. 14, source 26](Zero_Hour_Reforged_Guide.pdf#page=14)
- Replaced the obsolete package-manifest command in the embedded command sheet. The sheet now lists the PDF attachments and points to the README for release hashes. The helper’s header identifies Revision 55 as the edition that introduced it.
- Clarified what to keep when removing a build on page 16 and where to open both attachments on page 19.
- Fixed a backup and restore defect that allowed inherited `TAR_OPTIONS` exclusions to omit saves silently. Preserved exact profile paths containing line breaks. Clarified how the helper handles symbolic links, hardlinked saves and custom profile paths. [Backup and restore](README.md#back-up-and-restore-a-profile)
- Corrected the Zero Hour and base Generals folder prompts. Omitting `-root` resumes discovery. The disc procedure now reuses one destination across media. [Guide pp. 5–6](Zero_Hour_Reforged_Guide.pdf#page=5)
- Preserved the upstream `Release test` arguments in the low-memory test retry. The observer example pins both the map seed and the simulation seed. [Guide p. 14](Zero_Hour_Reforged_Guide.pdf#page=14)
- Extended the six cover links across their gold page numbers and aligned the page 16 footer with the other interior pages.
- Synchronized the online launch arguments, lightweight Git tag label and exact font copyright notice with their sources. The README now identifies optional command blocks and shows how to extract both companions.
- Fixed the page 4 build check so Git’s preference to hide untracked files cannot make a modified checkout appear clean.
- Changed the page 13 transfer check to compare two distinct files byte for byte. It reports a match only when the copies agree. The command sheet retains SHA-256 for comparison between computers.
- Made the backup helper’s output independent of verbose shell aliases and kept fish startup messages out of the documented path captures. The checksum example now leaves the terminal in the extracted guide directory.
- Corrected the accessibility coordinates for the cover photograph and four vector figures. Their tags now identify the areas that contain the artwork on the printed pages.

## Revision 55 - 2026-12-06

The ten-file distribution covered game `v4.5.2` at the same pinned commit as Revision 56. [Revision 55 findings and verification](#revision-55-findings-and-verification)

### Added

- Added the fish backup helper with private backup directories, a portable digest manifest and isolated recovery.
- Distributed editable HTML and separate command and source companions alongside the PDF. Both text companions were also embedded.
- Added a first-run desktop route for Steam Game Mode, per-file checks for optional art and a reversible firewall rule scoped to one peer and interface.

### Changed

- Condensed the 46-page Revision 54 to 15 US Letter pages. Combined the cover and contents, kept each task together and placed the printable worksheet on one page.
- Reorganized settings, launch options, game-data discovery and online play. Moved full source URLs to the text companion.

### Fixed

- Required a clean checkout, the full release pin, successful compilation, the executable and its overlay before reporting a successful build.
- Corrected active-profile resolution, runtime log locations, side-by-side upgrades and rollback of the shared KDE entry.
- Distinguished the Windows download from the native Linux build, Steam’s bundled base archives from other retail layouts, and built-in modes from external total conversions.

## Revision 54 - 2026-12-06

### Added

- Added vector workflow diagrams, path and evidence references, preflight diagnostics, installation checkpoints, command identifiers, privacy and preservation guidance, release checks and an expanded printable worksheet.

### Changed

- Rebuilt the 46-page guide around six parts and 17 chapters. Reflowed tables, chapter headers and contents. Retained the teal and gold palette and serif, sans-serif and monospaced type. Set body text at 10.5 pt and code at 9 pt. The cover photograph was placed at 6.5 inches wide for 308 native PPI.
- Rebuilt the tagged HTML and PDF with linked contents, named destinations, hierarchical bookmarks, table structure, photograph alternative text and a three-column index.
- Distinguished upstream reports, historical observations and runtime evidence. Preserved the 76 original external URLs and the original `Sources.txt` bytes. Regenerated `Commands.txt` from the revised procedures.

### Fixed

- Required a full commit check, explicit GPU selection, build exit and executable checks, and fish pipeline status checks.
- Scoped LAN firewall rules and their reversal, separated online launch, and matched the files selected for art checksums.
- Corrected XDG and custom profile resolution. Used unique full backups, isolated recovery and an old build for rollback. [Revision 54 verification](#revision-54-verification)

## Revision 53 - 2026-12-03

### Added

- Added `README.md`, `CHANGELOG.md` and a CC BY 4.0 `LICENSE` for publication on 2026-12-04.

### Changed

- Updated the published evidence for the release pin, launcher, art, package availability, service status and command examples. [Revision 53 verification](#revision-53-verification)
- Condensed the README and clarified the guide’s scope, validation limits and attachment extraction in the 2026-12-06 packaging review. Its four-file distribution retained the original 35-page PDF and license byte for byte.

## Revision 52 - 2026-12-03

### Added

- Recorded successful responses from the server directory (reference 7) and KDE source (reference 59). Revision 53 superseded this edition the same day. This is the only change identified in the surviving revision note.

## Audit records

Dates, file counts, page numbers and test results in these records apply to the named edition.

### Revision 57 verification

| Check | Result |
| --- | --- |
| Package | Tested the downloaded archive, matched both inventories against its five root entries and ran the README digest check on a fresh extraction. The license includes the embedded font notices and both full license texts. |
| Reading and navigation | Rendered all 19 US Letter pages using Poppler and MuPDF. Checked 19 bookmarks, 25 named destinations, 63 internal and 116 external link annotations. All 16 tables, four vector figures, cover photograph and printable worksheet are retained. |
| Accessibility | The PDF passed all 117,622 automated PDF/UA-1 checks in veraPDF 1.30.4. Checked the five figure bounds, readable annotation labels, table header associations and the interior folios. Manual screen-reader evaluation remains open. |
| Commands and references | The 26 printed fish blocks and 17 additional examples passed syntax checks. All 73 printed command lines survived extraction. The two embedded text files matched their source copies. The source list contains 105 numbered references, with 58 paths checked against the pinned commit. Of the 47 other URLs, 45 returned HTTP 200. ModDB and SteamDB declined automated requests. |
| Native tests | Two additional Debian x86-64 executables ran against pinned upstream code. Filesystem tests passed 165 checks covering overlay priority, writes outside the read-only overlays, directory listings, case resolution and read-only roots. The macOS-only variant skipped. HUD geometry and audio-mix policy tests passed 6,145 checks. These CPU tests exercised neither graphics nor sound devices. |
| Runtime fixtures | Reproduced the effect of changing working directory on a relative profile override, the KDE helper’s relative data path, and an optional art link losing its target after relocation. Fixtures used temporary folders and stand-in archive files. |
| Recovery | Tested a hidden save, hardlinks, fractional modification times and user metadata. An archive made by the previous helper also restored. Permissions on recovery remain private. |
| Target checks | The complete game build on CachyOS, licensed gameplay, GPU rendering, physical audio, live multiplayer and a manual assistive-technology session require a suitable target system. |

### Edition comparison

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

### Revision 56 verification

| Check | Result |
| --- | --- |
| Navigation | 19 pages, 19 bookmarks, 25 named destinations, 63 internal links and 115 external link annotations. The six cover shortcuts include their printed page numbers. The chapter and four direct figure links land at their destinations, including two separate locations on p. 9. |
| Artwork and tables | Four labeled vector figures with matching PDF/HTML alternatives, 16 semantic tables, and one historical JPEG. All five tagged figure bounds were checked against the artwork. The embedded JPEG matches the archived photograph. SHA-256 `b51e41dbde03f04fa493ea44694ef776f537b84bf1a16be76835930ac542ee78`. |
| PDF structure | The final PDF passed all 118,479 automated PDF/UA-1 checks in veraPDF 1.30.4. The previous distribution passed 118,473 checks. All six fonts are embedded Unicode subsets. Both final attachments match their source text byte for byte. |
| Print and copy | All 19 pages rendered through Poppler and MuPDF. The review covered margins, figure labels, link rectangles, table columns and worksheet space. All 71 printed command lines survived extraction. The 26 printed fish blocks and 15 additional examples passed syntax checks. |
| Editable source | The publication audit reproduced all 19 page images from the HTML with WeasyPrint 70. The earlier copy edit changed pages 5, 12, 16 and 19. The final audit rendered all pages through Poppler and MuPDF, checked the cover’s clickable page numbers and measured the page 16 footer against the other interior pages. |
| Engine and recovery | Pinned folder-selection and profile tests ran on Debian fixtures. The result was 11 tests, 138 checks and zero failures. The helper backed up and recovered disposable default, XDG and custom profiles, preserved hidden files and hardlinked saves, and rejected a corrupt archive before creating a recovery directory. A saved game survived both backup and restore with an inherited `TAR_OPTIONS=--exclude=Save`. |
| Source references | The 103 entries include 56 references checked against files at the pinned Git commit, including their line ranges. Of the 47 other URLs, 44 returned HTTP 200 on the final direct check. ModDB and SteamDB limited automated access, and GitHub’s API reached its rate limit. Git independently resolved the live tag to the documented commit. Indexed listings and the project FAQ corroborated the two third-party references. |
| Five-file distribution | Both documented inventories match the archived filenames. The ZIP passed its integrity test. The README’s digest check passed on the extracted PDF and helper. The package example in the PDF attachment ran in the extracted directory. Tests exercised the build check with untracked files hidden, compared matching and mismatched copies of an art file, and restored a backup after the checksum check in the same terminal session. |
| Target-machine checks | The native build stopped at its development dependency check. A complete CachyOS build, hardware rendering, licensed gameplay, HD art, live multiplayer and manual screen-reader use remain unverified. |

The release retained the pinned build, asset discovery checks, fish commands, peer-scoped LAN rule, isolated recovery and old-build rollback from Revision 55.

### Revision 55 findings and verification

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

### Revision 54 verification

- The four publication files were the PDF, README, changelog and license. The 46-page US Letter PDF was 1,358,172 bytes. SHA-256 `4e84810641e70744e2f047c0a14898f582d530a115b448e236cadafca56657f4`.
- MuPDF and PDFium rendered all 46 pages. The PDF contained 33 bookmarks and 746 link annotations. The review found zero duplicate coordinate/target pairs, invalid page-number targets, replacement characters or extracted text outside the page.
- The reviewers matched normalized lines across 35 command-reference blocks. They did not run or syntax-check the changed commands.
- The rebuild used extracted PDF material and WeasyPrint 68.0. The original HTML/CSS, full-resolution photograph and original renderer (70.0) were unavailable. The public package contained the four publication files. The worksheet was printable.
- Fish, qpdf and veraPDF were unavailable for this review. PowerShell, a native CachyOS build, GPU behavior, gameplay, LAN, online play, HD art and manual screen-reader use were untested. Some optional diagrams, accessibility details and references still needed review. Earlier tests apply to the editions in which they ran.

### Revision 53 verification

- The 2026-12-06 packaging review verified the original 35-page PDF and both embedded attachments. PDF SHA-256 `8440987ce42f381fcb264bea595a1dbf4199e28525d409497f03fd39d955f459`.
- The 2026-12-03 audit checked the tag, launcher, art release and game claims against `3248db5`. All linked files existed at the pin. All packages named in the pacman examples were in the Arch repositories. Of 40 cited repository files, 21 matched `main` at `2f8d3cc`.
- The status page (reference 8) showed the `eu1` server online on the review date. References 7 and 59 blocked automated reads during the final pass.
- The reviewers parsed and ran the Konsole blocks with fish 3.7.0 and Bash 5.2. They used stand-ins for `sudo`, `vulkaninfo`, `ctest`, the build script and the game. They sourced the `build.local.sh` line in Bash and skipped the PowerShell line.
- The audit did not compile `v4.5.2` or `main`, or exercise LAN, online play or HD art. The PDF records no further changes from Revision 52.

### Proposals recorded on 2026-12-06

The Revision 53 packaging review made the following recommendations for a later rebuild. The P0–P2 labels are the priorities assigned at the time. Completed work appears under the revision that delivered it.

- P0 — Recover semantic HTML/CSS, original cover asset and matching renderer; preserve existing tags, table associations, link relationships, bookmarks and attachments.
- P0 — Verify pinned source before compilation, check actual build exit status, protect existing staged builds, and redesign backup, restore and rollback to avoid unintentional overwrites.
- P0 — Distinguish source, syntax, stand-in, historical and actual runtime evidence; test on CachyOS before claiming successful native operation.
- P1 — Resolve duplicated link annotations at source, improve link descriptions and clickable areas, and restore worksheet navigation.
- P1 — Enlarge reference and index typography, reflow contents, improve text extraction and use available whitespace for functional information.
- P1 — Obtain a higher-native-resolution cover crop, preserve attribution and avoid artificial upscaling.
- P1 — Standardize XDG and build paths, harden desktop-entry generation, align checksum file selection, and clarify stable/development update procedures.
- P1 — Add installation checkpoints, expected outcomes, reversible configuration and diagnostic verification; synchronize embedded commands with the guide.
- P2 — Refine tables, running headers, functional vector diagrams, worksheet design, rights metadata and reading pathways while preserving accessibility.
- P2 — Revalidate PDF/UA, manually inspect reading order and test command copying, cross-renderer behavior, all links, page geometry and release metadata.

The original HTML/CSS and full-resolution photograph were unavailable to that review. That packaging pass included no independent second review, fresh veraPDF run or gameplay validation.

### Earlier evidence

Revision 53 records that Revision 47 built and started game `v4.3.2` on Debian 13. The release date was unrecorded. Other early comparisons in this changelog come from the [recovered editions](#edition-comparison).
