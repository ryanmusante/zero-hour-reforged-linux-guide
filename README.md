# Zero Hour Reforged on CachyOS

[Open the 19-page guide](Zero_Hour_Reforged_Guide.pdf) · [Read the changelog](CHANGELOG.md)

**Revision 57 · 6 December 2026.** Ryan Musante’s independent guide covers building and playing Zero Hour Reforged v4.5.2 on x86-64 CachyOS with KDE Plasma, fish and a working Vulkan driver. The build instructions use commit `3248db55c8edbf7a3dc4b9ff9e497d9944f0f451`. [Pinned release](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/releases/tag/v4.5.2)

You need licensed game data for both Zero Hour and the original Generals. Steam Zero Hour normally includes the base archives in `ZH_Generals`. For other editions, have the original Generals files available when the game asks for them. [Project FAQ](https://zerohour.gg/help)

## Package contents

The ZIP contains exactly **5 files**, all at its root.

| File | Purpose |
| --- | --- |
| [Zero_Hour_Reforged_Guide.pdf](Zero_Hour_Reforged_Guide.pdf) | Illustrated guide, printable test sheet, embedded commands and numbered sources |
| [README.md](README.md) | Reading order, package checks and backup instructions |
| [LICENSE](LICENSE) | Guide and helper license, plus copyright and license notices for the embedded Noto fonts |
| [CHANGELOG.md](CHANGELOG.md) | Release notes by guide revision, edition comparisons and audit results |
| [profile-backup.fish](profile-backup.fish) | Locate, back up and restore a game profile |

## Reading route

| Pages | Task |
| --- | --- |
| 1–2 | Choose a route from the cover. The contents page links every chapter and all four figures. |
| 3–7 | Prepare CachyOS, verify the release commit, build the engine, locate the retail archives and play an offline skirmish. Page 6 diagrams which files the game reads and where it writes. |
| 8–10 | Adjust settings and shortcuts, compare AI difficulty, read the day/night timeline and find the active profile. |
| 11–13 | Host a LAN match, join the online directory or install custom maps and optional art. Page 13 covers the separate retail installation for Rise of the Reds. |
| 14–17 | Use launch flags and isolated tests, recover a profile, roll back an update or diagnose a startup failure. |
| 18–19 | Print the local test record on page 18. Page 19 identifies the sources, tests performed and checks that still require a gaming PC. |

## PDF attachments

Extract the ZIP and open the PDF in a local reader. Its **Attachments** panel contains `Commands.txt` with fish examples organized by page and `Sources.txt` with 105 numbered references. Choose the block for your task and run its lines in order. The GPU examples are alternatives. Apply firewall or menu-removal commands only when you intend those changes. Page 4 sets the shell variables used in later examples.

With Poppler installed, run these commands in the extracted directory. Expect two embedded text files and 19 US Letter pages.

```fish
pdfdetach -list Zero_Hour_Reforged_Guide.pdf
pdfinfo Zero_Hour_Reforged_Guide.pdf
```

To save the two companions as plain text, run this from the extracted guide directory. It creates a fresh folder and prints its location.

```fish
set companions (mktemp -d -- "$PWD/guide-notes.XXXXXXXX" | string collect)
and pdfdetach -savefile Commands.txt -o "$companions/Commands.txt" Zero_Hour_Reforged_Guide.pdf
and pdfdetach -savefile Sources.txt -o "$companions/Sources.txt" Zero_Hour_Reforged_Guide.pdf
and printf '%s\n' "$companions"
```

## Verify the download

In the directory containing the downloaded ZIP, list its contents and test the archive. The listing should match the five names above and the test should report no errors.

```fish
unzip -Z1 zero-hour-reforged-linux-guide-rev57.zip
unzip -t zero-hour-reforged-linux-guide-rev57.zip
```

In the extracted directory, check the PDF and backup helper against their SHA-256 release digests. Run this in fish.

```fish
printf '%s\n' \
    '15a2fe123100360fdbe7d64eecb6b65b2e08b1b093ea99f0802bfd05527a7e79  Zero_Hour_Reforged_Guide.pdf' \
    'e7b85880af68f9e456193168f29f708693db342e54a662d4ada07057e3a15a5f  profile-backup.fish' | sha256sum --check --strict -
```

Expected output

```text
Zero_Hour_Reforged_Guide.pdf: OK
profile-backup.fish: OK
```

## Back up and restore a profile

After the first game run creates the profile, close the game. Run the helper as your desktop user from the extracted directory, with the same exported profile settings as your game launcher. The `-N` option skips fish startup files so their output cannot be mistaken for a backup path. An absolute `ZH_USER_DATA_DIR` selects a custom profile. If the old launcher used a relative custom path, look for a known save under both the launch directory and the retail game root. The game changes working directory during startup. Once you find the intended profile, use its absolute path for both the launcher and helper. Confirm the save is in the location printed below.

```fish
fish -N profile-backup.fish path
```

Create a backup and record the directory it prints. The helper uses fish, GNU coreutils, GNU findutils, GNU tar with extended-attribute support, and gzip. It recognizes a profile with saved games, installed custom maps, replays (including archived replays) or a supported hotkey file. It includes hidden files and ignores GNU tar’s `TAR_OPTIONS` preferences so an exclusion cannot silently omit saves. It stops if it finds symbolic links or special files inside the profile. Ordinary hardlinked files are supported. The archive records subsecond modification times and Linux `user.*` extended attributes when available. Recovery keeps files private and requires a filesystem that supports the attributes you want to restore. Copy the entire backup directory off drive, including `profile.tar.gz` and `SHA256SUMS`. Keep the copy private because a profile can contain a saved sign-in token.

```fish
set backup (fish -N profile-backup.fish backup | string collect)
and printf '%s\n' "$backup"
```

If you made a backup with an earlier helper while GNU tar exclusions were active, recover it and check for a known save. A matching digest verifies the stored archive bytes. If a save is missing, create a fresh backup from the original profile. Earlier archives still restore their contents. Back up the original profile again with this helper to preserve its user attributes and subsecond timestamps.

To test recovery, use the same fish session or set `backup` to the absolute path of a backup directory you created. Restore verifies the digest and extracts into a fresh directory under your home. If tar reports a recovery problem, the helper shows the diagnostic and the recovery folder to inspect. Page 15 shows how to launch the game against that recovered profile and reload a known save.

```fish
set recovery (fish -N profile-backup.fish restore "$backup" | string collect)
and printf '%s\n' "$recovery"
```

## Credits and rights

The guide and backup helper are distributed under Creative Commons Attribution 4.0 International. The embedded Noto Sans, Noto Serif and Noto Sans Mono subsets use the SIL Open Font License. Both license texts are in the combined license file. [LICENSE](LICENSE) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

The cover uses the historical crop and tint of “Dust in the wind,” a U.S. Army photograph by Spc. Brandon Bednarek. DVIDS lists the photograph as public domain. Its use implies no military endorsement. [Photograph and credit](https://www.dvidshub.net/image/457470/dust-wind) · [DVIDS terms](https://www.dvidshub.net/about/copyright)

Reforged is independent of Electronic Arts. Command & Conquer and Generals are EA trademarks. Game assets and other third-party material retain their respective terms. [EA source release](https://github.com/electronicarts/CnC_Generals_Zero_Hour) · [Reforged project](https://github.com/olcayseygan/CnCGeneralsZH-Reforged)
