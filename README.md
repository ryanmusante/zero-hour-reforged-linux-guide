# Zero Hour Reforged on CachyOS

A native Linux installation and reference guide for Zero Hour Reforged v4.5.2 on CachyOS with KDE Plasma. [Zero Hour Reforged](https://zerohour.gg/) is a fan project based on the source code released by Electronic Arts under GPL-3.0. Licensed copies of Command & Conquer: Generals and Zero Hour are required; the original game archives are read in place.

[**Open or download the PDF**](Zero_Hour_Reforged_Guide.pdf) · 35 pages · 527 KiB · US Letter

## Edition and scope

| Field | Value |
| --- | --- |
| PDF edition | Revision 53 — 3 December 2026 |
| Package review | 6 December 2026; original PDF retained |
| Game | v4.5.2, commit `3248db5` |
| Platform | CachyOS, KDE Plasma |
| Format | PDF 1.7, tagged, PDF/UA-1 declaration |
| Language | English (en-US) |
| Author | Ryan Musante |
| Attachments | `Commands.txt`, `Sources.txt` |
| File size | 539,213 bytes |
| License | [CC BY 4.0](LICENSE), with third-party exclusions below |

Upstream: [CnCGeneralsZH-Reforged](https://github.com/olcayseygan/CnCGeneralsZH-Reforged).

## Contents

| Part | Pages | Coverage |
| --- | --- | --- |
| Front matter | 1–4 | Cover, contents, prerequisites, quick start and conventions |
| I · Install | 5–8 | System preparation, source retrieval, compilation and menu integration |
| II · Play | 8–15 | Game-data discovery, graphics, sound, controls, game modes, profiles, saves and replays |
| III · Multiplayer | 16–18 | LAN and online play |
| IV · Art, add-ons and mods | 19–21 | Optional HD art and supported custom content |
| V · Command line and maintenance | 21–28 | Switches, environment variables, tests, backups, updates and removal |
| VI · Reference | 28–35 | Troubleshooting, printable worksheet, glossary, 76 sources and index |

## Requirements and compatibility

- Licensed Generals and Zero Hour installations from Steam, disc or Windows; patched 1.04 game data is preferred in the guide.
- Vulkan-capable graphics with the appropriate GPU driver. The AMD package example is not universal; consult Chapter 1 for Intel and NVIDIA alternatives.
- Build dependencies and sufficient storage for source, compilation and optional art. The optional rebuilt models alone are approximately 8.8 GB as reported in the original edition.
- Commands are documented for fish and bash. The recorded shell checks used older versions and stand-ins, not a complete native installation.
- Rise of the Reds and other total conversions are outside the supported scope of this edition.

## Reading and using the guide

Download the PDF to use its 30 bookmarks, linked contents, citations, chapter cross-references and index. GitHub's preview may not support internal links. Print on US Letter; use fit-to-printable-area if necessary for the cover. Page 30 contains the printable run worksheet.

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
- The original README records automated veraPDF 1.30.4 PDF/UA-1 validation. No fresh conformance certification is claimed for this packaging review.
- Six review passes identified improvements for a future edition. This package preserves the original PDF byte-for-byte rather than claiming those changes have been implemented. See [CHANGELOG.md](CHANGELOG.md) for the outstanding work.

## File integrity

```fish
sha256sum Zero_Hour_Reforged_Guide.pdf
```

Expected SHA-256:

```text
8440987ce42f381fcb264bea595a1dbf4199e28525d409497f03fd39d955f459
```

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

See [CHANGELOG.md](CHANGELOG.md) for the original revision history, packaging changes and proposed next-edition work. The PDF remains Revision 53.
