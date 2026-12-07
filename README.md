# Zero Hour Reforged on CachyOS

[Open the 19-page PDF](Zero_Hour_Reforged_Guide.pdf) · [Audit and revision history](CHANGELOG.md)

Revision 56, 6 December 2026. This independent guide covers the native Linux build of Zero Hour Reforged v4.5.2 on x86-64 CachyOS with KDE Plasma and fish. Ryan Musante authored the original guide.

## Start here

1. Follow pages 3–7 from system preparation through an offline skirmish. The cover offers six direct routes. Page 2 links every chapter and all four figures.
2. Use pages 8–10 to adjust the eight options tabs, check key bindings, compare difficulties and find your active profile. Pages 11–13 cover LAN, online play, custom maps and optional art.
3. Use pages 14–17 for launch flags, isolated tests, backups, rollback and startup diagnosis. Print page 18 for a local test record. Page 19 identifies the checks performed and what still requires a gaming PC.

The native Linux build reads licensed game data. Steam Zero Hour normally includes the base Generals archives. Other distributions also need access to the original Generals data. [Project FAQ](https://zerohour.gg/help) · [Pinned release](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/releases/tag/v4.5.2)

## Package contents

| File | Purpose |
| --- | --- |
| [Zero_Hour_Reforged_Guide.pdf](Zero_Hour_Reforged_Guide.pdf) | The 19-page illustrated guide, with linked contents, four figures and a printable test record |
| [README.md](README.md) | Reading order, verification and backup instructions |
| [LICENSE](LICENSE) | Creative Commons BY 4.0 terms for the guide and helper, and the SIL Open Font License for the embedded Noto fonts |
| [CHANGELOG.md](CHANGELOG.md) | Revision history, edition comparisons and test results |
| [profile-backup.fish](profile-backup.fish) | Find the active profile, create a verified backup, or restore to a new directory |

## PDF attachments

Open the PDF’s **Attachments** panel for `Commands.txt` and `Sources.txt`. The command sheet contains the fish examples. The source index gives the full URLs for the numbered citations. Run command blocks in the order shown. Page 4 defines the shell variables used later in the guide.

With Poppler installed, list the attachments and check the page count from the extracted folder.

```fish
pdfdetach -list Zero_Hour_Reforged_Guide.pdf
pdfinfo Zero_Hour_Reforged_Guide.pdf
```

The expected results are the two text attachments and 19 US Letter pages.

## Verify the PDF and backup helper

Use these digests for this five-file package. The final **Package** example in the embedded command sheet refers to the earlier distribution’s separate checksum file.

```fish
sha256sum -- Zero_Hour_Reforged_Guide.pdf profile-backup.fish
```

Expected output

```text
cf9cd1c56aee90fb6a5431a5f4092265b5fd5437c36e2076593778502e7e0fc7  Zero_Hour_Reforged_Guide.pdf
53c7670010c7a18ada80bed7b4b50c793a7419746f27d58129a85ddd95058639  profile-backup.fish
```

## Backup and recovery

Close the game. Start in this directory with the same profile environment you used for the game. Page 15 has the full procedure. For a custom profile, use its absolute path when setting `ZH_USER_DATA_DIR`. Check the path before making a backup.

```fish
fish profile-backup.fish path
```

The helper uses fish and the GNU coreutils, findutils, tar and gzip available on CachyOS. Run it as your desktop user. A successful backup prints a unique directory under your home. Copy both the archive and its manifest for off-drive storage. Only restore archives you made. Restore writes to a fresh directory and checks the digest before extracting. The backup routine accepts ordinary files and directories. If it finds a symbolic link, device or socket, it names the entry so you can review it separately.

## Credits and rights

Adapted from *Zero Hour Reforged on CachyOS* by Ryan Musante, © 2026. Revision 56 builds on the illustrated Revision 53 and audited Revisions 54–55. It restores the cover treatment and two historical figures, adds an AI chart and startup decision tree, and corrects gameplay procedures. The guide and its original contributions are licensed under Creative Commons Attribution 4.0 International. [License](LICENSE) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

The cover preserves the supplied crop and tint of “Dust in the wind,” a U.S. Army photograph by Spc. Brandon Bednarek. DVIDS identifies it as public domain. Use of the U.S. military imagery implies no endorsement. The embedded Noto font subsets retain their SIL Open Font License. [Photograph and credit](https://www.dvidshub.net/image/457470/dust-wind) · [DVIDS terms](https://www.dvidshub.net/about/copyright) · [Font license](LICENSE)

The Reforged project is independent of Electronic Arts. Game assets, quoted interface labels and all third-party trademarks retain their respective terms. Command & Conquer and Generals are trademarks of Electronic Arts. [Original EA source](https://github.com/electronicarts/CnC_Generals_Zero_Hour) · [Reforged project](https://github.com/olcayseygan/CnCGeneralsZH-Reforged)
