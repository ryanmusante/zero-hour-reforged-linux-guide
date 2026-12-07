# Zero Hour Reforged on CachyOS

[Open the 19-page PDF](Zero_Hour_Reforged_Guide.pdf) · [Read or edit the offline HTML edition](Guide.html) · [Audit and revision history](CHANGELOG.md)

Revision 56, 6 December 2026. This independent guide covers the native Linux build of Zero Hour Reforged v4.5.2 on x86-64 CachyOS with KDE Plasma and fish. Ryan Musante authored the original guide.

## Start here

1. Follow pages 3–7 from system preparation through an offline skirmish. The cover offers six direct routes. Page 2 links every chapter and all four figures.
2. Use pages 8–10 to adjust the eight options tabs, check key bindings, compare difficulties and find your active profile. Pages 11–13 cover LAN, online play, custom maps and optional art.
3. Use pages 14–17 for launch flags, isolated tests, backups, rollback and startup diagnosis. Print page 18 for a local test record. Page 19 identifies the checks performed and what still requires a gaming PC.

The native Linux build reads licensed game data. Steam Zero Hour normally includes the base Generals archives. Other distributions also need access to the original Generals data. [Project FAQ](https://zerohour.gg/help) · [Pinned release](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/releases/tag/v4.5.2)

## Package contents

| File | Purpose |
| --- | --- |
| [Zero_Hour_Reforged_Guide.pdf](Zero_Hour_Reforged_Guide.pdf) | US Letter guide with linked contents, bookmarks, source links and a one-page run record |
| [Guide.html](Guide.html) | Editable offline edition with the historical photograph, four vector figures and print stylesheet embedded |
| [Commands.txt](Commands.txt) | Page-keyed fish commands, optional procedures and extended play notes |
| [Sources.txt](Sources.txt) | Numbered source URLs, including the pinned engine files and selected upstream tests |
| [profile-backup.fish](profile-backup.fish) | Resolve the active profile, create a verified full backup or restore an isolated copy |
| [CHANGELOG.md](CHANGELOG.md) | Findings, fixes, validation scope and earlier revision history |
| [LICENSE](LICENSE) / [FONT-LICENSE.txt](FONT-LICENSE.txt) | Guide license and notices for the embedded Noto font subsets |
| [SHA256SUMS](SHA256SUMS) | Integrity manifest for all other files in this directory |

Open the PDF in a local reader for navigation and attachments. The PDF embeds copies of `Commands.txt` and `Sources.txt`. The ZIP also supplies these as ordinary files. Run individual command blocks in their documented order. Page 4 defines the shell paths used in later examples.

## Verification

From this extracted directory, verify the complete release.

```fish
sha256sum --check SHA256SUMS
```

Each listed file should report `OK`. With Poppler installed, check the PDF metadata and list its attachments.

```fish
pdfinfo Zero_Hour_Reforged_Guide.pdf
pdfdetach -list Zero_Hour_Reforged_Guide.pdf
```

Expected values include 19 pages, 612 × 792 pt, `Tagged: yes`, and two text attachments. The included PDF SHA-256 is `cf9cd1c56aee90fb6a5431a5f4092265b5fd5437c36e2076593778502e7e0fc7`.

## Backup and recovery

Close the game. Start in this directory with the same profile environment you used for the game. Page 15 has the full procedure. For a custom profile, use its absolute path when setting `ZH_USER_DATA_DIR`. Check the path before making a backup.

```fish
fish profile-backup.fish path
```

The helper uses fish and the GNU coreutils, findutils, tar and gzip available on CachyOS. Run it as your desktop user. A successful backup prints a unique directory under your home. Copy both the archive and its manifest for off-drive storage. Only restore archives you made. Restore writes to a fresh directory and checks the digest before extracting. The backup routine accepts ordinary files and directories. If it finds a symbolic link, device or socket, it names the entry so you can review it separately.

## Rebuild the PDF

`Guide.html` contains the editable text, links, CSS, original JPEG and all four SVG figures. Open it directly in a browser for offline reading. For a matching print layout, use WeasyPrint 70.0 and installed Noto Sans, Noto Serif and Noto Sans Mono fonts. The example writes a separate PDF. Update the text companions if you edit their corresponding examples or references.

```fish
weasyprint --pdf-variant pdf/ua-1 \
    --attachment Commands.txt --attachment-relationship Supplement \
    --attachment Sources.txt --attachment-relationship Supplement \
    Guide.html Guide-rebuilt.pdf
```

Check page geometry, bookmark destinations and accessibility again after editing. The distributed PDF passed veraPDF 1.30.4’s automated PDF/UA-1 checks. Manual screen-reader testing and a complete CachyOS game build or play session remain outside the recorded tests.

## Credits and rights

Adapted from *Zero Hour Reforged on CachyOS* by Ryan Musante, © 2026. Revision 56 builds on the illustrated Revision 53 and audited Revisions 54–55. It restores the cover treatment and two historical figures, adds an AI chart and startup decision tree, and corrects gameplay procedures. The guide and its original contributions are licensed under Creative Commons Attribution 4.0 International. [License](LICENSE) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

The cover preserves the supplied crop and tint of “Dust in the wind,” a U.S. Army photograph by Spc. Brandon Bednarek. DVIDS identifies it as public domain. Use of the U.S. military imagery implies no endorsement. The embedded Noto font subsets retain their SIL Open Font License. [Photograph and credit](https://www.dvidshub.net/image/457470/dust-wind) · [DVIDS terms](https://www.dvidshub.net/about/copyright) · [Font license](FONT-LICENSE.txt)

The Reforged project is independent of Electronic Arts. Game assets, quoted interface labels and all third-party trademarks retain their respective terms. Command & Conquer and Generals are trademarks of Electronic Arts. [Original EA source](https://github.com/electronicarts/CnC_Generals_Zero_Hour) · [Reforged project](https://github.com/olcayseygan/CnCGeneralsZH-Reforged)
