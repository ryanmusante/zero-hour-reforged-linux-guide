# Zero Hour Reforged on CachyOS

A guide to building Zero Hour Reforged v4.5.2 from source as a native Linux game on CachyOS and playing it from the KDE Plasma application menu. The project's site, [zerohour.gg](https://zerohour.gg/), describes Zero Hour Reforged as a fan project built on the source code that Electronic Arts released under GPL-3.0. The guide covers installation, graphics, sound and controls, game modes and computer opponents, saves and replays, LAN and online multiplayer, optional HD art, custom maps and content (total conversions are not supported), command-line switches, environment variables, tests, backups, updates, removal and troubleshooting. It requires licensed copies of Command & Conquer: Generals and Zero Hour, which the game reads in place without copying them. Its statements about v4.5.2 are checked against the project's source code and documents; Revision 53 did not build v4.5.2 or exercise LAN, online play or HD art (see [Sources and verification](#sources-and-verification)).

[**Open the PDF**](Zero_Hour_Reforged_Guide.pdf) · 35 pages · 527 KiB · US Letter · Revision 53, 3 December 2026

## At a glance

| Field | Value |
| --- | --- |
| Edition | Revision 53 (complete edition) |
| Date | 3 December 2026 (2026-12-03) |
| Game | Zero Hour Reforged v4.5.2 (tag v4.5.2, commit 3248db5) |
| Platform | CachyOS with the KDE Plasma desktop |
| Requires | Licensed Command & Conquer: Generals and Zero Hour |
| Pages | 35 |
| File | [Zero_Hour_Reforged_Guide.pdf](Zero_Hour_Reforged_Guide.pdf), 539,213 bytes |
| Format | PDF 1.7, tagged; declares PDF/UA-1 and passes the veraPDF 1.30.4 automated PDF/UA-1 checks |
| Language | English (en-US) |
| Author | Ryan Musante |
| Attachments | `Commands.txt`: every command block of the guide, by chapter; `Sources.txt`: every source address of the guide, by reference number |
| License | [CC BY 4.0](LICENSE) for the author's text, tables, original figures and layout; third-party material is excluded (see [License](#license)) |

## What's inside

| Part | Pages | Summary |
| --- | --- | --- |
| Cover | 1 | Game version, platform, edition, author and the six parts |
| Contents | 2 | Every chapter with its sections and start page |
| Before you start | 3–4 | At a glance (what you need, a four-command quick start) and how to use this guide (conventions, what works with v4.5.2) |
| Part I · Install | 5–8 | Chapters 1–2: prepare CachyOS, then download and build the game and add it to the application menu |
| Part II · Play | 8–15 | Chapters 3–7: start the game, set up the picture, sound and controls, pick a mode and find the files the game writes |
| Part III · Multiplayer | 16–18 | Chapters 8–9: play over a local network without a server, or online through zerohour.gg |
| Part IV · Art, add-ons and mods | 19–21 | Chapters 10–11: add the optional HD art, and see which custom content the game accepts |
| Part V · Command line and maintenance | 21–28 | Chapters 12–15: command-line switches and environment variables, the project's tests and packages, and backing up, updating and removing the game |
| Part VI · Reference | 28–35 | Chapters 16–17: troubleshooting and the run worksheet, then terms, sources and verification, and the index |

## Scope

- Game: Zero Hour Reforged v4.5.2 (tag v4.5.2, commit 3248db5), the newest release on 3 December 2026, from the project's repository at [github.com/olcayseygan/CnCGeneralsZH-Reforged](https://github.com/olcayseygan/CnCGeneralsZH-Reforged); the Windows launcher, v2.0.7 of 30 November, still installed v4.5.2, so Windows players had the same version for LAN and online play.
- Platform: CachyOS with the KDE Plasma desktop; other desktops work, but their menu names differ. Commands run in fish, CachyOS's default shell, or in bash.
- Graphics: a Vulkan driver. The install command ends with `vulkan-radeon` for AMD; on Intel graphics replace it with `vulkan-intel`, and on NVIDIA delete it and keep the driver CachyOS installed.
- Game files: licensed Command & Conquer: Generals and Zero Hour from Steam, a disc or a Windows installation, read in place and never written to; a patched 1.04 installation such as Steam's is the safer source.
- Space and time: several gigabytes of free space and one long first build; the optional rebuilt models alone are about 8.8 GB.
- Status with v4.5.2 on 3 December 2026, as rated on page 4: building on CachyOS fixed for GCC 15 and later but unconfirmed (the project had not yet confirmed a build on Arch); skirmish and campaigns work; LAN with any platform reported; online untested; HD art copied by hand from a Windows PC; Rise of the Reds and other mods not supported.
- Not covered: Rise of the Reds and other mods, which the game no longer loads; the `-fps` switch; the switches for testing networks and graphics.
- Development branch: building the unreleased `main` branch is optional; the branch changes daily, and its build cannot join v4.5.2 players.
- Currency: release, launcher, server directory and art-release facts are as checked on 3 December 2026, when `main` stood 75 commits past v4.5.2; Chapter 15 lists what the next release changes.

## Reading the PDF

- Bookmarks (30 entries) cover the front matter, the six parts, every chapter, terms, sources and the index; citations, page numbers and chapter references are clickable links, and reference numbers open their sources.
- GitHub's in-browser PDF preview ignores links inside PDFs, so download the file to use them.
- Print on US Letter (8.5 × 11 in); the run worksheet in Chapter 17 (page 30) is meant to be printed, one sheet per attempt.
- Extract the two attached text files, `Commands.txt` and `Sources.txt`, with Poppler's `pdfdetach -saveall -o <dir> Zero_Hour_Reforged_Guide.pdf`, where `<dir>` is an existing folder.

## Sources and verification

- The PDF lists 76 numbered references in seven groups: project releases, documents and service; build and packaging files at v4.5.2; game source files at v4.5.2; CachyOS, Arch Linux and KDE; tools and manuals; mods and media; development branch and contact. The attached `Sources.txt` lists every address.
- Links to files in the project's repository are pinned to tag v4.5.2 at commit `3248db55c8edbf7a3dc4b9ff9e497d9944f0f451`; references 73 to 75 are pinned to commit `2f8d3cc5eeeecf30dc09f9134bf53d8412dc6da8`, where the project's `main` branch stood on 3 December 2026.
- On 3 December 2026 the v4.5.2 tag still resolved to the pinned commit and was the newest release tag, launcher v2.0.7 installed v4.5.2, the server directory listed a server online, and the project's repository had no art release.
- Every statement about v4.5.2 was checked again against the cited source code and documents at the pinned commit, and the option names are the ones v4.5.2 shows. Every repository file linked at that commit exists there, every package in the pacman commands exists in Arch Linux's repositories, and the other addresses answered.
- On 3 December 2026 `main` stood 75 commits past the tag, and 21 of the 40 repository files cited at v4.5.2 were unchanged on it.
- The final pass re-read the other addresses except references 7 (the server directory) and 59 (the KDE source file), which turned automated readers away at the time; Revision 52 recorded both as answering on 3 December 2026.
- Every Konsole block in `Commands.txt` parses in fish 3.7.0 and bash 5.2 and ran in both shells in a throwaway home folder, with stand-ins for `sudo`, `vulkaninfo`, `ctest`, the build script and the game; the final pass fed the server listing a canned reply, the `build.local.sh` line was sourced by bash, and the PowerShell line was not run.
- The shells used, fish 3.7.0 and bash 5.2, are older than the fish 4.9.3 and bash 5.3.20 in Arch Linux's repositories on 4 December 2026 (CachyOS builds on Arch Linux); the guide reports no run in those versions.
- Revision 47 built and started v4.3.2 on Debian 13, whose default compiler is GCC 14; the start-up, folder-discovery, profile, staging and menu-entry files it ran are unchanged in v4.5.2, but the build script has since gained its compiler log, and C is compiled as C17 for GCC 15 and later.
- Not yet tested for Revision 53: neither v4.5.2 nor `main` was built, and LAN, online and HD art were not exercised.

## Trademarks

Product and company names are trademarks of their respective owners. Command & Conquer and EA are trademarks of Electronic Arts Inc. CachyOS is a registered European Union trademark owned by Peter Jung on behalf of the CachyOS project. Steam is a trademark of Valve Corporation. KDE is a registered trademark of KDE e.V. Vulkan is a registered trademark of the Khronos Group Inc. Direct3D, PowerShell and Windows are trademarks of the Microsoft group of companies. Linux is the registered trademark of Linus Torvalds in the U.S. and other countries. Arch Linux is a trademark of Levente Polyák and Judd Vinet on behalf of Arch Linux. AMD is a trademark of Advanced Micro Devices, Inc. Intel is a trademark of Intel Corporation or its subsidiaries. NVIDIA is a trademark of NVIDIA Corporation. Names are used only to identify the products and organizations concerned; their use does not imply affiliation with or endorsement by their owners.

## License

Text, tables, original figures and layout © 2026 Ryan Musante, licensed under [CC BY 4.0](LICENSE) (Creative Commons Attribution 4.0 International).

The license does not cover third-party material:

- The cover photograph on page 1, a cropped and tinted strip of “Dust in the wind” (20 April 2011), a U.S. Army photograph by Spc. Brandon Bednarek ([DVIDS image 457470](https://www.dvidshub.net/image/457470)), credited on pages 1 and 34. DVIDS marks it public domain, and its use is subject to the [DVIDS copyright terms](https://www.dvidshub.net/about/copyright); the appearance of U.S. Department of War (DoW) visual information does not imply or constitute DoW endorsement.
- Interface labels, messages and program output quoted from Zero Hour Reforged (for example on pages 4, 6, 7, 10, 11 and 28), which remain under their owners' terms.

Product names, logos and trademarks are not licensed. The embedded font subsets (Open Sans, Noto Serif and DejaVu Sans Mono) remain under their own licenses.

Suggested attribution: “Zero Hour Reforged on CachyOS” © 2026 Ryan Musante, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Link the title to this repository as the source and indicate if changes were made.

## Changelog

See [CHANGELOG.md](CHANGELOG.md). Current edition: Revision 53, 3 December 2026.
