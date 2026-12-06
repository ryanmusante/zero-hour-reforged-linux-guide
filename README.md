# Zero Hour Reforged on CachyOS

A native Linux installation and reference guide for Zero Hour Reforged v4.5.2 on CachyOS with KDE Plasma. [Zero Hour Reforged](https://zerohour.gg/) is a fan project based on the source code released by Electronic Arts under GPL-3.0. Licensed copies of Command & Conquer: Generals and Zero Hour are required; the original game archives are read in place.

[**Open or download the PDF**](Zero_Hour_Reforged_Guide.pdf) · 46 pages · 1,326 KiB · US Letter

## Edition and scope

| Field | Value |
| --- | --- |
| PDF edition | Revision 54 — 6 December 2026 |
| Package review | 6 December 2026; rebuilt PDF |
| Game | v4.5.2, commit `3248db5` |
| Platform | CachyOS, KDE Plasma |
| Format | PDF 1.7, tagged, PDF/UA-1 declaration (not independently revalidated) |
| Language | English (en-US) |
| Author | Ryan Musante |
| Attachments | `Commands.txt`, `Sources.txt` |
| File size | 1,358,172 bytes |
| License | [CC BY 4.0](LICENSE), with third-party exclusions below |

Upstream: [CnCGeneralsZH-Reforged](https://github.com/olcayseygan/CnCGeneralsZH-Reforged).

## Contents

| Part | Coverage |
| --- | --- |
| Front matter | Cover, linked contents, prerequisites, quick start, evidence and path conventions |
| I · Install | System preparation, source verification, compilation and menu integration |
| II · Play | Game-data discovery, graphics, sound, controls, game modes, profiles, saves and replays |
| III · Multiplayer | LAN and online play, restricted firewall scope, separate launcher guidance |
| IV · Art, add-ons and mods | Optional HD art and consistent checksum verification |
| V · Command line and maintenance | Switches, environment, tests, unique backups, staged recovery, updates and removal |
| VI · Reference | Troubleshooting, 21-check worksheet, glossary, 76 references, verification and index |

## Requirements and compatibility

- Licensed Generals and Zero Hour installations from Steam, disc or Windows; patched 1.04 game data is preferred in the guide.
- Vulkan-capable graphics with the appropriate GPU driver. The AMD package example is not universal; consult Chapter 1 for Intel and NVIDIA alternatives.
- Build dependencies and sufficient storage for source, compilation and optional art. The optional rebuilt models alone are approximately 8.8 GB as reported in the original edition.
- Revision 54 uses fish for Linux commands, with PowerShell and configuration-file examples separately labelled. The original command tests do not cover changed commands.
- Rise of the Reds and other total conversions are outside the supported scope of this edition.

## Reading and using the guide

Download the PDF to use its 33 bookmarks, linked contents, citations, chapter cross-references and index. GitHub's preview may not support internal links. Print on US Letter; use fit-to-printable-area if necessary for the cover. Chapter 17 contains the printable run worksheet.

The two embedded text attachments can be extracted with Poppler. Use an existing absolute output directory to avoid the extraction error observed with `.` during review. In fish, from the directory containing the PDF:

```fish
mkdir -p "$HOME/zh-guide-attachments"
pdfdetach -saveall -o "$HOME/zh-guide-attachments" Zero_Hour_Reforged_Guide.pdf
```

`Commands.txt` is a reference collection, not a script to execute wholesale. Review individual blocks, prerequisites and effects before use. `Sources.txt` contains the numbered source addresses.

## Evidence and limitations

Revision 53 documents source checks against the pinned v4.5.2 commit `3248db55c8edbf7a3dc4b9ff9e497d9944f0f451`. Its development references 73–75 use commit `2f8d3cc5eeeecf30dc09f9134bf53d8412dc6da8`. Release, launcher, service and development observations in the edition are dated 3 December 2026, not live status guarantees.

- Source and command checks are not runtime confirmation. The recorded fish 3.7.0 and bash 5.2 tests used stand-ins for system and game operations; PowerShell was not run.
- Revision 47 built and started v4.3.2 on Debian 13. This does not establish a successful v4.5.2 CachyOS build.
- Revision 53 did not build v4.5.2 or the development branch, or exercise LAN, online play or HD art. Treat compatibility statements accordingly.
- The original README records automated veraPDF 1.30.4 PDF/UA-1 validation. Revision 54 was rebuilt as a tagged PDF with a PDF/UA-1 declaration; independent conformance validation and screen-reader tests were not available.
- Revision 54 implements a substantial semantic rebuild, legibility and workflow improvements, command corrections, synchronized attachments and regenerated navigation. The original authoring source was not supplied; the reconstruction is not a guarantee of exact semantic equivalence. See [CHANGELOG.md](CHANGELOG.md) for completed work and outstanding tests.

## File integrity

```fish
sha256sum Zero_Hour_Reforged_Guide.pdf
```

Expected SHA-256:

```text
4e84810641e70744e2f047c0a14898f582d530a115b448e236cadafca56657f4
```

## Trademarks

Product and company names are trademarks of their respective owners. Command & Conquer and EA are trademarks of Electronic Arts Inc. CachyOS is a registered European Union trademark owned by Peter Jung on behalf of the CachyOS project. Steam is a trademark of Valve Corporation. KDE is a registered trademark of KDE e.V. Vulkan is a registered trademark of the Khronos Group Inc. Direct3D, PowerShell and Windows are trademarks of the Microsoft group of companies. Linux is the registered trademark of Linus Torvalds in the U.S. and other countries. Arch Linux is a trademark of Levente Polyák and Judd Vinet on behalf of Arch Linux. AMD is a trademark of Advanced Micro Devices, Inc. Intel is a trademark of Intel Corporation or its subsidiaries. NVIDIA is a trademark of NVIDIA Corporation. Names are used only to identify the products and organizations concerned; their use does not imply affiliation with or endorsement by their owners.

## License

Text, tables, original figures and layout © 2026 Ryan Musante, licensed under [CC BY 4.0](LICENSE) (Creative Commons Attribution 4.0 International).

The license does not cover third-party material:

- The cover photograph on page 1, a cropped and tinted strip of “Dust in the wind” (20 April 2011), a U.S. Army photograph by Spc. Brandon Bednarek ([DVIDS image 457470](https://www.dvidshub.net/image/457470)), credited on the cover and in Sources and verification. DVIDS marks it public domain, and its use is subject to the [DVIDS copyright terms](https://www.dvidshub.net/about/copyright); the appearance of U.S. Department of War (DoW) visual information does not imply or constitute DoW endorsement.
- Interface labels, messages and program output quoted from Zero Hour Reforged (throughout the guide), which remain under their owners' terms.

Product names, logos and trademarks are not licensed. The embedded font subsets (Open Sans, Noto Serif and DejaVu Sans Mono) remain under their own licenses.

Suggested attribution: “Zero Hour Reforged on CachyOS” © 2026 Ryan Musante, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Link the title to this repository as the source and indicate if changes were made.

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for the revision history, implemented changes and outstanding validation. The PDF is Revision 54.
