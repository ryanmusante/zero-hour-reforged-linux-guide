# Changelog

This changelog follows [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/).
Numbered revisions identify the Zero Hour guide. Tags such as `v4.5.2`, `v5.1.0` and `v6.0.1` identify the game.

## [Unreleased]

## Revision 59 - 2026-12-25

### Technical review

- Verified all upstream tags and commits through `v6.0.1` (`d36889b2eb759b20be157b1d9f4978cd2dca66b4`, tagged 25 December 2026) and `v6.0.0` (`42323ab91b10b5433998d50e447a5723ca7a5ec4`, tagged 24 December 2026) alongside `v5.1.0` (`389d4cb852648d65198c371afe0316c6e014abd2`) and `v4.5.2` (`3248db55c8edbf7a3dc4b9ff9e497d9944f0f451`). Confirmed that `releases/latest` now resolves to `v6.0.1` with zero GitHub binary assets while `zerohour.gg` serves the compiled Linux packages.
- Stream-downloaded and hashed all four live 25 December 2026 [Linux downloads](README.md#check-a-linux-download) (`zero-hour-reforged-6.0.1-x86_64.AppImage`, `zero-hour-reforged-6.0.1-linux-x86_64.tar.zst`, `CnCGeneralsZHReforged-2.1.0-x86_64.AppImage` and `CnCGeneralsZHReforged-2.1.0-x64.tar.gz`) while retaining the 16 December 2026 `v5.1.0` and `2.0.9` rollback ledger.
- Audited current x86-64 CachyOS host defaults: KDE Plasma 6 on Wayland (`kwin_wayland`), `fish` 4.x, `chwd` GPU profile management (`amd`, `intel` and `nvidia-open-dkms`), PipeWire audio (`pipewire`, `pipewire-alsa`, `pipewire-pulse` and `wireplumber`), `ufw` enabled after post-install setup, Dolphin’s `Properties › Permissions › Is executable` checkbox and the explicit `extra/fuse2` package requirement for direct Type-2 AppImage execution (`dlopen(): error loading libfuse.so.2` when absent, with `--appimage-extract` documented as the non-FUSE fallback).
- Confirmed clean compatibility with Arch and CachyOS `cmake` 4.5.x and `gcc` 16.2.x against upstream `GeneralsMD/Code/CMakeLists.txt` (`cmake_minimum_required(VERSION 3.20)`, `CMAKE_C_STANDARD 17` and target `CXX_STANDARD` 17/20).
- Parsed all 60 fish command blocks in `Commands.txt`, all README fish examples and `profile-backup.fish` with `fish --no-config --no-execute`, and executed the helper’s 15-check clean-room `--self-test` suite across valid recovery, `HotkeyProfiles/`-only profiles, symlink and FIFO rejection, symlinked backup directories, digest tampering and truncated single-zero-block `ustar` streams.
- Recompiled the 25-page `%PDF-1.7` ISO 14289-1 PDF/UA-1 tagged and bookmarked guide (`Zero_Hour_Reforged_Guide.pdf`) with pure 6-Noto-font-subset embedding matching `LICENSE`, 251 accessible link annotations with `/Contents` descriptions and `/Tabs /S` tab order, zero `qpdf --check` or `pdfinfo -struct` diagnostics and visual layout inspection across all 25 rendered pages.

### Added

- Added 18 vector engineering schematics, quantitative benchmark charts and diagnostic decision trees across the 25-page [guide](Zero_Hour_Reforged_Guide.pdf) plus structured release, simulation-benchmark and CachyOS readiness tables in [README.md](README.md), retaining the authentic DVIDS 457470 cover photograph and exact 25-page reference numbering (`pages 1–25`).
- Documented `v6.0.0` and `v6.0.1` side-by-side external mod support (`-mod <folder>` and `-modpatch <folder>` mounting per-mod faction tabs on [page 13](Zero_Hour_Reforged_Guide.pdf#page=13) without overwriting retail archives, noting the stale FAQ wording on `zerohour.gg/help`), 100-unit factory queues with `Factory Badge`, seven localized languages including Arabic (`-language arabic`), huge-to-titanic random map terrain cell scaling (`672×672` vs `1,600×1,600`), 13 AI personalities, built-in modes (`Direct Strike`, `Apocalypse`, `Art of Defense`, `King of the Hill`, `Deathmatch`, `Nomad` and `One Flag`), the unified single-page Online and offline Home screens and upstream simulation step-time benchmarks (`10,000`-unit battle, `8-Hard-AI` and `32-Insane-AI`).
- Expanded `Commands.txt` from 55 to 60 verified fish blocks (adding CachyOS `fuse2` and `--appimage-extract` workflows, `v6.0.1` pinned source build and isolated profile validation, `-mod` / `-modpatch` multi-tab launch and `HotkeyProfiles/` verification) and expanded `Sources.txt` from 116 to 128 primary references while pinning KDE `kmenuedit` `[59]` to immutable tag `v6.8.4`.
- Upgraded `profile-backup.fish` (`chmod 0755`) with `HotkeyProfiles/` profile recognition for `v6.0.0+`, symlinked-backup-directory rejection on restore, `LC_ALL=C` plus `TAR_OPTIONS` and `GZIP` isolation, `--help`, `--version` and an automated 15-check `--self-test` mode.

### Changed

- Updated [page 8](Zero_Hour_Reforged_Guide.pdf#page=8) and [page 23](Zero_Hour_Reforged_Guide.pdf#page=23) for the `v6.0.1` three-pane `1920×1080` Options screen (left rail with search, seven pages folding `World` and `Effects` under `Graphics`, `Look` and `Quality` presets and 106 live preview cards) and the interactive drawn `Hotkeys` keyboard with drag-and-drop binding, relocated `Grid Keys` and dated `HotkeyProfiles/` exports.
- Updated [page 13](Zero_Hour_Reforged_Guide.pdf#page=13) and [page 22](Zero_Hour_Reforged_Guide.pdf#page=22) for the `v6.0.1` `ArchiveFileSystem.cpp` `isForkArchive` allowlist (`ReforgedOptionPreviews.big` active, `ReforgedTurkiye.big` retired alongside ignored `ReforgedNormals.big`) and noted withdrawal of the experimental Android build after `v5.1.0`.
- Updated [page 16](Zero_Hour_Reforged_Guide.pdf#page=16), [page 20](Zero_Hour_Reforged_Guide.pdf#page=20) and [page 24](Zero_Hour_Reforged_Guide.pdf#page=24) to prioritize `v6.0.1` (`d36889b...`) while preserving `v5.1.0` (`389d4cb...`) and `v4.5.2` (`3248db5...`), documenting that `v6.0.0` and `v6.0.1` reject cross-version multiplayer rooms and that replays recorded before `v6.0.0` require their original build.

### Fixed

- Resolved CachyOS Type-2 AppImage launch failures on fresh installations by adding `fuse2` to the host preparation transaction and documenting `--appimage-extract` when FUSE 2 is intentionally omitted.
- Matched Dolphin’s KDE Plasma 6 permission checkbox label (`Properties › Permissions › Is executable`) on [page 20](Zero_Hour_Reforged_Guide.pdf#page=20) and clarified CachyOS’s default-enabled `ufw` firewall posture for LAN UDP ports `8086` and `8088` on [page 11](Zero_Hour_Reforged_Guide.pdf#page=11).
- Rejected symbolic-link backup directory arguments in `profile-backup.fish restore` before reading `SHA256SUMS` or `profile.tar.gz` and added deterministic zero-block and lone-zero-block `ustar` truncation tests to `--self-test`.

## Revision 58 expanded edition - 2026-12-16

### Technical review

- Adjusted the PDF reading order so copied text keeps each contents link under its heading, each figure with its caption and each numbered step with its instruction. The layout and attachments are unchanged.
- Added a check for a trailing backslash in the custom profile path. The game and Linux can interpret it differently.
- Replaced the blank [test sheet](Zero_Hour_Reforged_Guide.pdf#page=18) with 24 cross-references and guidance for recording failures, retesting and verifying recovery.
- Checked both release commits and recalculated the sizes and SHA-256 values of all four [Linux downloads](README.md#check-a-linux-download).
- Added archive and staging dependencies to page 3. Both examples use the default build directory in the checkout. Added checks for a linked build directory, the executable, overlay and KDE helper.
- Checked 55 embedded fish examples. Matched the low-memory retry on page 14 to the attachment with two build jobs and one test at a time. Added an absolute path check for menu changes and a timestamp to the save listing.
- Compared newly created archives with the closed game’s profile and rejected symbolic links and special files before extraction. Tested the helper with fish 3.6.0, 4.0.2 and 4.9.3 against GNU tar 1.34 and 1.35 in disposable Linux profiles.
- Extended [package verification](README.md#verify-the-download) to the changelog and license. Updated the Rise of the Reds reference to its download listing.

### Added

- Expanded the [guide](Zero_Hour_Reforged_Guide.pdf) from 19 to 25 pages without renumbering the walkthrough, figures or test reference.
- Added [pages 20–25](README.md#reading-route) on Linux downloads, missing saves, HD art links, control changes, multiplayer failures and older backups.
- Recorded four [Linux filenames, sizes and observed SHA-256 values](README.md#check-a-linux-download). These digests identify the downloaded copies. The publisher supplied no digests on the download page.
- Added save and artwork checks to the [PDF attachments](README.md#pdf-attachments), bringing the total to 55 fish examples. Retained the 116 numbered references and linked four more sources.

### Changed

- Explained [which build folder gets replaced](README.md#choose-an-installation) and where to keep personal files.
- Clarified [what the source checks cover](README.md#what-the-source-checks-cover) on page 20. Artwork can change between builds of the same commit. Page 22 directs readers to the terminal for download messages.
- Clarified both [retail folder prompts](README.md#if-the-game-asks-for-data-again) and which reports remain enabled under the [launcher’s privacy settings](README.md#launcher-privacy).

### Fixed

- Restored [backup compatibility](README.md#back-up-and-restore-a-profile) with GNU tar 1.34 by checking the last block in its listing. GNU tar 1.35 uses its missing end marker warning. Both paths reject incomplete endings before extraction.
- Rejected empty and root-only archives before extraction. Preserved the archive format and manifest for complete backups.
- Checked recovered profiles for game data, symbolic links and special files before returning a path. A recognized profile can still lack a particular save.

## Revision 58 - 2026-12-15

### Added

- Added a separate [Linux v5.1.0 installation](README.md#choose-an-installation) beside the illustrated v4.5.2 walkthrough. Each version uses its own checkout, build and test profile.
- Restored advanced procedures from Revisions 53 and 54 in `Commands.txt`. Added sources 106–116 without renumbering earlier references.

### Changed

- Distinguished the v4.5.2 skirmish economy from the optional AI Bonus Income setting in v5.1.0.
- Identified Red Alert Style as an older layout and explained how to enable Squad Builds in v5.1.0.

### Fixed

- Distinguished game 5.1.0 downloads from launcher 2.0.9 files on page 16.
- Required fresh clone destinations and an absolute path for the one-run retail override. Added package names for `cmp` and `lspci`.
- Required two distinct, nonempty regular files for art comparisons. Preserved trailing line breaks in profile paths.
- Ignored inherited `GZIP` flags and stopped on backup creation warnings. Checked the exact manifest and gzip stream before recovery.
- Stopped extraction on checksum errors and digest mismatches. Distinguished the two failures in the helper’s messages.
- Made the [recovery launch test](README.md#launch-the-recovered-profile) independent of the build session. Added a separate [standalone archive procedure](README.md#recover-an-older-standalone-archive) for Revisions 53 and 54.

## Revision 57 - 2026-12-06

### Added

- Added a staged artwork check before retiring a checkout. Moving the build can break links to the original art.
- Extended profile recognition to map-only, replay-only and hotkey-only profiles. Retained support for save-only profiles.
- Documented [custom map placement](Zero_Hour_Reforged_Guide.pdf#page=13) with `Maps/Arena/Arena.map` and identified maps that supply their own player scripts.

### Changed

- Preserved fractional modification times and Linux `user.*` attributes in new backups. Retained recovery of earlier archives and surfaced extraction diagnostics.
- Improved PDF link descriptions and excluded decorative headers and page numbers from the reading order.

### Fixed

- Corrected the search for [existing saves](Zero_Hour_Reforged_Guide.pdf#page=10) when a relative `ZH_USER_DATA_DIR` resolves under the retail root after startup.
- Blocked [KDE shortcut changes](Zero_Hour_Reforged_Guide.pdf#page=16) with a relative `XDG_DATA_HOME`.
- Allowed either a byte comparison or a matching digest on the HD art worksheet.

## Revision 56 - 2026-12-06

### Added

- Added a seven-preset AI chart, a startup decision tree and links to all four figures with text alternatives.
- Added a reading route, release digest checks and profile recovery examples to the README.

### Changed

- Expanded the guide from 15 to 19 pages. Restored the illustrated cover, file-loading diagram and day/night timeline. Added 24 result fields and room for a retest on [page 18](Zero_Hour_Reforged_Guide.pdf#page=18).
- Combined the Noto font notices and SIL Open Font License with the guide license in `LICENSE`.

### Removed

- Reduced the [package](README.md#package-contents) from ten files to five. Removed `Guide.html` and the separate font notice. Kept `Commands.txt` and `Sources.txt` embedded in the PDF.
- Removed the package-level `SHA256SUMS`. Kept release digests in the README and a private `SHA256SUMS` with each profile backup.

### Fixed

- Prevented inherited `TAR_OPTIONS` exclusions from silently dropping saves. Earlier backups can pass a digest check despite omissions. Verify a known save after recovery.
- Preserved exact profile paths through shell startup and line breaks. Clarified hard links, symbolic links and custom profile handling.
- Corrected [disc and folder selection](Zero_Hour_Reforged_Guide.pdf#page=5). Reused one extraction destination across discs and documented how omitting `-root` restores discovery.
- Required the build check to show untracked files even when Git normally hides them.
- Corrected [keyboard layouts](Zero_Hour_Reforged_Guide.pdf#page=8) and per-layout binding files for v4.5.2.
- Corrected [day/night timing and AI ratings](Zero_Hour_Reforged_Guide.pdf#page=9). Matches start at noon. Dusk follows five game minutes later. Night reduces fog-clearing radius by 20% and leaves weapon range unchanged.
- Distinguished the seven difficulty presets from campaign scripts and identified modes that disable the classic cycle.
- Added the peer’s [LAN acceptance step](Zero_Hour_Reforged_Guide.pdf#page=11). Distinguished local solo Play vs AI from [relay-based Team vs AI](Zero_Hour_Reforged_Guide.pdf#page=12).
- Corrected [save and replay arguments](Zero_Hour_Reforged_Guide.pdf#page=14), retained `Release test` for low-memory retries and fixed both seeds in the observer example.
- Required distinct files for local artwork comparisons and retained SHA-256 for comparisons between computers.
- Corrected figure bounds, cover links and obsolete package verification instructions.

## Revision 55 - 2026-12-06

### Added

- Introduced `profile-backup.fish` with private backup directories, portable digest manifests and isolated recovery.
- Added first-run desktop instructions for Steam Game Mode and per-file artwork checks.
- Added a firewall preview, an allowance for one LAN peer on one interface and a matching removal command.

### Changed

- Condensed 46 pages to 15. Combined the cover and contents and kept the test sheet on one page.
- Packaged editable HTML and separate copies of the two PDF attachments. Moved full source URLs into `Sources.txt`.

### Fixed

- Required a clean checkout, the full commit, no local build override, successful compilation, an executable and the staged overlay before declaring success.
- Distinguished Steam’s bundled Generals archives from other retail layouts and explained the temporary `-root` override.
- Corrected XDG profile lookup and separated compiler output from runtime logs.
- Replaced a fixed online endpoint with a directory lookup. Explained how to switch builds without deleting the shared KDE shortcut.
- Distinguished built-in modes from external conversions. Directed Rise of the Reds users to a separate retail installation.

## Revision 54 - 2026-12-06

### Added

- Added workflow diagrams, preflight diagnostics, installation checkpoints, privacy guidance and a larger printable worksheet.

### Changed

- Rebuilt the 46-page guide around six parts and 17 chapters with linked contents, structured tables, bookmarks and an index.
- Regenerated `Commands.txt` and preserved `Sources.txt` with all 76 original external URLs.

### Fixed

- Required the full commit, GPU selection, successful build status and executable checks. Checked fish pipeline results.
- Scoped LAN rules and rollback, separated online launch and corrected the artwork checksum selection.
- Corrected custom profile paths and introduced unique full backups, isolated recovery and rollback to the old build.

## Revision 53 - 2026-12-03

### Added

- Added `README.md`, `CHANGELOG.md` and a CC BY 4.0 `LICENSE` for publication on 2026-12-04.

### Changed

- Updated the source, launcher, art, package and service records for v4.5.2.
- Shortened the README on 2026-12-06 and clarified attachment extraction and test limits. Preserved the original 35-page PDF and license in the four-file package.

## Revision 52 - 2026-12-03

### Added

- Recorded responses from the server directory and KDE source, references 7 and 59. Revision 53 superseded this edition the same day.

**Edition comparison**

The Revision 56 comparison covered 41 earlier guide texts across 318 pages, plus the separate 15-page Revision 55. Revision 59 retains the 25-page numbering introduced in expanded Revision 58 while updating upstream coverage through `v6.0.1` and current CachyOS packages.

| Earlier editions | Where to find it |
| --- | --- |
| R19, R34, R36 and R47 | Compatibility and acceptance tables on pages 2 and 5–6, startup diagnosis on page 17 and the 24-check test record on page 18 |
| R53 and R54 | Cover photograph on page 1, file priority on page 6, controls on page 8 and the proportional 990-second day/night timeline on page 9 |
| R54 and R55 | Separate LAN and online procedures on pages 11–12, profile recovery on page 15 and rollback on page 16 |
| Expanded R58 and R59 | Worked examples on pages 20–25 covering Linux `v6.0.1` / `v5.1.0` downloads, `fuse2` AppImage readiness, profile precedence, overlay symlinks, interactive `Hotkeys` exports, multiplayer version gates and standalone archive recovery |

**Verification records**

The recorded release commits are `d36889b2eb759b20be157b1d9f4978cd2dca66b4` (`v6.0.1`), `42323ab91b10b5433998d50e447a5723ca7a5ec4` (`v6.0.0`), `389d4cb852648d65198c371afe0316c6e014abd2` (`v5.1.0`) and `3248db55c8edbf7a3dc4b9ff9e497d9944f0f451` (`v4.5.2`).

| Edition | Evidence and limits |
| --- | --- |
| Revision 59 | Audited live tags through `v6.0.1`, live `zerohour.gg` endpoints and current CachyOS / Arch package metadata on 25 December 2026. Stream-hashed all four `v6.0.1` / `2.1.0` Linux downloads, syntax-checked 60 attached and all README fish blocks, ran 15 clean-room `profile-backup.fish --self-test` checks and visually inspected all 25 rendered PDF/UA-1 pages. ModDB returned HTTP 403 to automated probes. |
| Expanded Revision 58 | Checked both source tags and parsed 55 attached and ten README examples. Tested recovery with three earlier helpers and with empty, unrelated and incorrectly nested archives. |
| Revision 58 | The 19-page PDF passed automated PDF/UA-1 checks. The helper passed 34 disposable tests with fish 4.0.2. The new game route relied on source inspection. |
| Revision 57 | Debian CPU tests passed 165 filesystem checks and 6,145 interface and audio-policy checks. The macOS test was skipped. ModDB and SteamDB limited automated access. |
| Revisions 55–56 | Eleven folder and profile tests passed 138 checks on Debian. The native build stopped at its dependency check. UFW 0.36.2 parsed the firewall examples without changing live rules. |
| Revisions 55–57 | Automated PDF/UA-1 checks passed with veraPDF 1.30.4. The tracked PDF history skips Revision 55, which survives in separate records. |
| Revision 54 | Compared 35 command blocks without executing them. The original HTML, full-resolution photograph and renderer were unavailable. |
| Revision 53 | Tests used fish 3.7.0 and Bash 5.2 with stand-ins for privileged commands, Vulkan, CTest, the build and game. References 7 and 59 blocked the final automated check. |
| Revision 47 | A historical report recorded v4.3.2 starting on Debian 13. The date was unknown. |

Licensed retail gameplay, physical GPU rendering, physical PipeWire audio output, live peer multiplayer and manual assistive-technology testing still require execution on a physical CachyOS gaming workstation.

**Historical SHA-256 values**

| Artifact | SHA-256 |
| --- | --- |
| Revision 58 expanded PDF, 25 pages, 369,959 bytes | `b6edfbba1365cc4c6ecce9d2593965edfbb0afd215e5001f18535871903e9908` |
| Revision 58 `profile-backup.fish`, 9,761 bytes | `0f66bce276846e4fd50d6911832c00d755a10cecbb53e78db0c1818c3a5a1289` |
| Revision 56 cover photograph from Revision 53, 79,369 bytes | `b51e41dbde03f04fa493ea44694ef776f537b84bf1a16be76835930ac542ee78` |
| Revision 54 PDF, 46 pages, 1,358,172 bytes | `4e84810641e70744e2f047c0a14898f582d530a115b448e236cadafca56657f4` |
| Revision 53 PDF, 35 pages | `8440987ce42f381fcb264bea595a1dbf4199e28525d409497f03fd39d955f459` |
