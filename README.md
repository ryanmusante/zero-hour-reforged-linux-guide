# Zero Hour Reforged on CachyOS

**[Open the 25-page guide](Zero_Hour_Reforged_Guide.pdf)** · [Check Linux downloads](#check-a-linux-download) · [Back up a profile](#back-up-and-restore-a-profile) · [Changelog](CHANGELOG.md)

Ryan Musante · Revision 58 · Expanded 16 December 2026 · 25 pages

This independent guide covers native play on x86-64 CachyOS with KDE Plasma, fish and a working Vulkan driver. The PDF keeps its illustrated v4.5.2 walkthrough and adds a separate v5.1.0 route on [page 16](Zero_Hour_Reforged_Guide.pdf#page=16). Start on [page 20](Zero_Hour_Reforged_Guide.pdf#page=20) to choose between the Linux downloads and a source build. [Pages 21–25](#reading-route) cover profile, art, control, multiplayer and recovery problems.

You need licensed game data for both Zero Hour and the original Generals. Steam Zero Hour normally includes the base archives in `ZH_Generals`. For other editions, have the original Generals files available when the game asks for them. [Project FAQ](https://zerohour.gg/help)

## Choose an installation

| Goal | Start here |
| --- | --- |
| Play a Linux download | On the [download page](https://zerohour.gg/download), choose the standalone game AppImage or tar.zst for a separate copy. Check the filenames below before launching. |
| Build v5.1.0 | Complete page 3. In [Commands.txt](#pdf-attachments) follow the page 16 v5.1.0 checkout and isolated test. The [v5.1.0 tag](https://api.github.com/repos/olcayseygan/CnCGeneralsZH-Reforged/git/ref/tags/v5.1.0) points to `389d4cb852648d65198c371afe0316c6e014abd2`. |
| Reproduce the illustrated build | Follow pages 3–7 for [v4.5.2](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/releases/tag/v4.5.2) at `3248db55c8edbf7a3dc4b9ff9e497d9944f0f451`. Keep the matching builds for older saves and replays. |

Close the game and [back up an existing profile](#back-up-and-restore-a-profile) before testing an update. Keep the original installation intact. A launcher can change the selected installation.

- **Standalone game.** In Dolphin, allow execution of the trusted [AppImage](https://docs.appimage.org/introduction/quickstart.html). Open it, select your licensed data if prompted and verify a named save after restarting.
- **Source build.** Keep profiles and personal files outside `build-linux/ZeroHourReforged`. The [v5.1.0 build script](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/389d4cb852648d65198c371afe0316c6e014abd2/GeneralsMD/Code/Tools/build-posix.sh#L212-L232) replaces that folder when it stages the game. Use separate checkouts for the two releases. The menu helper applies only to staged builds.

**Version check.** On 16 December, the project website and Git tag showed v5.1.0. The [GitHub latest release API](https://api.github.com/repos/olcayseygan/CnCGeneralsZH-Reforged/releases/latest) returned v5.0.0 with no attached downloads. Check the exact version before joining a room. In v5.1.0, the host can enable **AI Bonus Income** in eligible rooms. The default uses human income rates. The older page 9 percentages describe v4.5.2.

**Controls after upgrading.** The Red Alert Style shortcuts and binding file on pages 8 and 10 apply to v4.5.2. Version 5.1.0 removes that layout. Enable Squad Builds in Options → Interface if you use the squad tray. Recheck your hotkeys. [Upstream changes](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/389d4cb852648d65198c371afe0316c6e014abd2/CHANGELOG.md)

Compare the first column of this [read-only lookup](https://man.archlinux.org/man/git-ls-remote.1.en) with the two commit IDs above. Expect one line per tag. Stop if either line is missing or differs. This checks which commits the project publishes under those tags.

```fish
git ls-remote --tags --refs https://github.com/olcayseygan/CnCGeneralsZH-Reforged.git refs/tags/v4.5.2 refs/tags/v5.1.0
```

### What the source checks cover

- **Checkout.** In `Commands.txt`, the examples for pages 4 and 16 check the local commit, [Git status](https://man.archlinux.org/man/git-status.1.en) and the absence of `build.local.sh`. Git status normally omits ignored files. Start with a fresh directory for each release. If you retry a build, check the terminal output before using an existing executable.
- **Build directory.** Both [v4.5.2](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/3248db55c8edbf7a3dc4b9ff9e497d9944f0f451/GeneralsMD/Code/Tools/build-posix.sh#L34-L74) and [v5.1.0](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/389d4cb852648d65198c371afe0316c6e014abd2/GeneralsMD/Code/Tools/build-posix.sh#L34-L74) clear `BUILD` before reading `build.local.sh`. Without that file, each uses `build-linux` inside its checkout. Staging replaces the `ZeroHourReforged` folder there. Keep profiles and archives elsewhere. Before retrying, confirm that `build-linux` is not a symbolic link and `build.local.sh` is still absent.
- **Build tools.** Both releases use GNU tar to unpack a [bzip2 archive](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/389d4cb852648d65198c371afe0316c6e014abd2/GeneralsMD/Code/Tools/vendor.sh#L677-L692) and [Perl to stage the game files](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/389d4cb852648d65198c371afe0316c6e014abd2/GeneralsMD/Code/Tools/stage-overlay.sh#L75-L76). If either step fails, check `pacman -Q tar bzip2 perl` after the page 3 package transaction.
- **Artwork.** The [v4.5.2](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/3248db55c8edbf7a3dc4b9ff9e497d9944f0f451/GeneralsMD/Code/Tools/vendor.sh#L642-L736) and [v5.1.0](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/389d4cb852648d65198c371afe0316c6e014abd2/GeneralsMD/Code/Tools/vendor.sh#L695-L789) scripts check downloaded artwork against the release channel or `art-latest` manifest. That list can change between builds of the same commit. Keep the archive names and digests with your build log. See the [test reference](Zero_Hour_Reforged_Guide.pdf#page=18) for the relevant checks. If art is missing, check the terminal first. Downloads run before the build script records compiler output in `build-linux/build.log`.

## Check a Linux download

The [Linux download page](https://zerohour.gg/download) groups the game and launcher under the same release heading. The **game** filenames carry version **5.1.0**. The **launcher** filenames carry **2.0.9**. Verify the byte count and digest before enabling execution. Use the standalone game for the [recovery test](#launch-the-recovered-profile).

| Program | Filename on 16 December 2026 | Bytes |
| --- | --- | ---: |
| Game | `zero-hour-reforged-5.1.0-x86_64.AppImage` | 99,854,840 |
| Game | `zero-hour-reforged-5.1.0-linux-x86_64.tar.zst` | 248,547,009 |
| Launcher | `CnCGeneralsZHReforged-2.0.9-x86_64.AppImage` | 129,492,100 |
| Launcher | `CnCGeneralsZHReforged-2.0.9-x64.tar.gz` | 122,673,485 |

<details>
<summary>Compare a downloaded file with the observed SHA-256 values</summary>

The four downloads matched these byte counts and SHA-256 values when checked again on 16 December 2026. The download page supplied no publisher digest. A match identifies the same bytes. If the filename or hash differs, check the project’s release information before running the file.

```fish
read -P 'Absolute path to the downloaded file: ' download
and string match -q '/*' -- "$download"
and test -f "$download"
and stat --format='%s bytes' -- "$download"
and sha256sum -- "$download"
```

Compare the byte count above and the digest below with the row for your exact filename. Stop if either differs.

```text
873467cbda1a6f019e4f86a8d51a0e262265cae46c339fe12a7f5da953df7867  zero-hour-reforged-5.1.0-x86_64.AppImage
964903c500c91a56635964aa32efcf5598153b357fbfc38c2a87f350aa82c987  zero-hour-reforged-5.1.0-linux-x86_64.tar.zst
a3458ee4b40c77432259bc7be7e426e79631dc42d7a9e0cdb943a8b1470d0235  CnCGeneralsZHReforged-2.0.9-x86_64.AppImage
717ac812d51e9384cd43e0a48899b82c0b89df533186b221e916a4832982bab0  CnCGeneralsZHReforged-2.0.9-x64.tar.gz
```

</details>

### If the game asks for data again

For v5.1.0, choose the Zero Hour folder containing `INIZH.big`. If the next prompt asks for **Generals**, choose the folder containing `Textures.big`. Check `ZH_Generals` inside the Steam installation first. The [v5.1.0 folder search](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/389d4cb852648d65198c371afe0316c6e014abd2/docs/configuration.md) checks an explicit `-root` path before the remembered path in `Registry.ini`. A fresh recovery profile can have different saved paths.

The [page 5 override](Zero_Hour_Reforged_Guide.pdf#page=5) checks for a readable, nonempty Zero Hour marker. Match the spelling and capitalization of `INIZH.big` on your disk. Use ordinary folder discovery if the two games are installed separately. The marker check cannot confirm that all required archives are present.

### Launcher privacy

The [project’s privacy notice](https://zerohour.gg/privacy) says turning off **Send play data** stops session and launcher error reports. Crash and multiplayer mismatch reports remain enabled. Linux behavior was not tested separately.

## Package contents

Keep these five files together in the same folder.

| File | Purpose |
| --- | --- |
| [Zero_Hour_Reforged_Guide.pdf](Zero_Hour_Reforged_Guide.pdf) | Illustrated guide, diagnostic reference, embedded commands and numbered sources |
| [README.md](README.md) | Reading order, package checks and backup instructions |
| [LICENSE](LICENSE) | Guide and helper license, plus copyright and license notices for the embedded Noto fonts |
| [CHANGELOG.md](CHANGELOG.md) | Release notes by guide revision, edition comparisons and test results |
| [profile-backup.fish](profile-backup.fish) | Locate, back up and restore a game profile |

## Reading route

| Pages | Task |
| --- | --- |
| 1–2 | Choose a route from the cover. The contents page links every chapter and all four figures. |
| 3–7 | Prepare CachyOS, verify the release commit, build the engine, locate the retail archives and play an offline skirmish. Page 6 diagrams which files the game reads and where it writes. |
| 8–10 | Adjust settings and shortcuts, compare AI difficulty, read the day/night timeline and find the active profile. |
| 11–13 | Host a LAN match, join the online directory or install custom maps and optional art. Page 13 covers the separate retail installation for Rise of the Reds. |
| 14–17 | Use launch flags and isolated tests, recover a profile, roll back an update or diagnose a startup failure. |
| 18–19 | Use page 18 to find the procedure for each of the 24 checks. Page 19 identifies the sources, tests performed and checks that still require a gaming PC. |
| [20](Zero_Hour_Reforged_Guide.pdf#page=20) | Identify the game and launcher, answer both retail folder prompts and test a first save. |
| [21](Zero_Hour_Reforged_Guide.pdf#page=21) | Find a save created under a different launch environment. |
| [22](Zero_Hour_Reforged_Guide.pdf#page=22) | Check the staged HD art links before moving a source checkout. |
| [23](Zero_Hour_Reforged_Guide.pdf#page=23) | Replace obsolete Red Alert Style shortcuts and restore the squad tray. |
| [24](Zero_Hour_Reforged_Guide.pdf#page=24) | Identify the failed step in a LAN or online match. |
| [25](Zero_Hour_Reforged_Guide.pdf#page=25) | Distinguish helper backups from older archives and find the right folder to launch. |

## PDF attachments

Both attachments match the **25-page edition**. The 53 earlier fish examples retain their page references. Page 21 adds a save-file check and page 22 checks the staged artwork. The end of the source list maps pages 20–25 to the original reference numbers and four additional links.

Open the guide directory and view the PDF in a local reader. Its **Attachments** panel contains `Commands.txt` with 55 fish examples organized by page and `Sources.txt` with 116 numbered references. Choose the block for your task and run its lines in order. The GPU examples are alternatives. Apply firewall or menu-removal commands only when you intend those changes. For v4.5.2, page 4 sets the shell variables used in later examples. For v5.1.0, use the separately named variables in the page 16 block. Continue only after the build prints its ready message.

Search for **EXTENDED REFERENCE** near the end of `Commands.txt` for details from the longer editions.

| Section | Tasks |
| --- | --- |
| A | Check hardware, record build logs, limit parallel jobs and isolate development builds. |
| B | Recognize retail folder names and locate the shared KDE menu entry. |
| C | Compare display settings, change keys and choose game modes. |
| D | Check profile caches, inspect transferred artwork and distinguish LAN from online failures. |
| E | Look up optional launch switches, command arguments and unattended tests. |
| F | Collect a reproducible test case and remove private details before reporting it. |

With Poppler installed, run these commands in the extracted directory. Expect two embedded text files and 25 US Letter pages.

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

If you downloaded a ZIP, check the archive before extraction. Use an absolute path. Look for the five guide files listed above and a successful integrity test.

```fish
read -P 'Absolute ZIP path: ' archive
and string match -q '/*' -- "$archive"
and test -f "$archive"
and unzip -Z1 "$archive"
and unzip -t "$archive"
```

In the extracted directory, verify all four companion files against the Revision 58 SHA-256 digests. These detect accidental changes. A digest shipped with a file cannot establish its origin.

```fish
printf '%s\n' \
    'b6edfbba1365cc4c6ecce9d2593965edfbb0afd215e5001f18535871903e9908  Zero_Hour_Reforged_Guide.pdf' \
    '0f66bce276846e4fd50d6911832c00d755a10cecbb53e78db0c1818c3a5a1289  profile-backup.fish' \
    '20a380514e986de67e11f75f18ab99aa6d5ffbefd3b189392a67523bb077fd7e  CHANGELOG.md' \
    'a76f0ebbf35b00596d8302da5b8727296f487e4ddf619afd816fafbc88ae987c  LICENSE' | sha256sum --check --strict -
```

Expected output

```text
Zero_Hour_Reforged_Guide.pdf: OK
profile-backup.fish: OK
CHANGELOG.md: OK
LICENSE: OK
```

## Back up and restore a profile

After the first game run creates the profile, close the game. Run the helper as your desktop user from the extracted directory, with the same exported profile settings as your game launcher. The `-N` option skips fish startup files so their output cannot be mistaken for a backup path. An absolute `ZH_USER_DATA_DIR` selects a custom profile. Use Linux path separators. The [game removes trailing backslashes](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/389d4cb852648d65198c371afe0316c6e014abd2/GeneralsMD/Code/GameEngine/Include/Common/EarlyOptions.h#L300-L329), which Linux can treat as part of the folder name. The helper stops on that ambiguity. Remove the trailing backslash and confirm the save location. If the old launcher used a relative custom path, look for a known save under both the launch directory and the retail game root. The game changes working directory during startup. Once you find the intended profile, use its absolute path for both the launcher and helper. Confirm the save is in the location printed below.

```fish
fish -N profile-backup.fish path
```

For the art inventory on page 13, use the bundled helper. Its optional `path --null` mode preserves line breaks in directory names. The transfer check requires two distinct, nonempty regular files.

The helper requires fish, GNU coreutils, GNU findutils, GNU diffutils (`cmp`), GNU tar with extended attributes, and gzip. Run `tar --version` to check the installed version. The helper uses the missing end marker warning on GNU tar 1.35. On 1.34 it checks the final block reported by GNU tar and rejects a missing or incomplete ending.

**If an earlier helper reported an unsupported warning option**, keep the original backup directory intact. That message alone does not indicate damage. Retry with the current helper after checking its digest above. If the original backup attempt left only a partial file, close the game and make a fresh backup from the original profile. Do not rename a partial file or regenerate the manifest to force a restore.

| Check | What to expect |
| --- | --- |
| Profile contents | The helper checks the source and the recovered copy for a recognizable profile. A settings or hotkey file, a Save or ReforgedArt folder, an installed custom map or a replay can identify it. Hidden files and ordinary hard links are included. |
| Source comparison | Before completing a backup, the helper uses [GNU tar’s comparison mode](https://man.archlinux.org/man/tar.1.en) to compare archived entries with the source. Keep the game closed until it prints a backup path. Changes to files added after the scan began may go undetected. |
| Backup stops | An internal symbolic link, a special file or a tar warning stops the backup for inspection. The helper ignores `TAR_OPTIONS` and `GZIP` settings that could omit saves or interrupt compression. |
| Recovery filesystem | The archive records subsecond modification times and available Linux `user.*` extended attributes. Restore to a filesystem that supports them. |

Create a backup and record the printed directory. Copy the **whole directory** to a separate drive. Keep `profile.tar.gz` with the helper’s private `SHA256SUMS` manifest. Preserve its single line and final newline. Protect both copies because the profile may contain a saved sign-in token.

```fish
set backup (fish -N profile-backup.fish backup | string collect)
and printf '%s\n' "$backup"
```

The restore command accepts verified helper-created directories containing both original files. Earlier tests confirmed recovery of a Revision 57 backup. For an older single tarball, follow the [standalone archive procedure](#recover-an-older-standalone-archive).

If GNU tar exclusions were active when you used an earlier helper, check the recovered copy for a known save. A matching digest verifies the stored archive bytes. It cannot detect an omitted file. If anything is missing, back up the original profile again with this helper to include those files and preserve user attributes and subsecond timestamps.

To test recovery, use the same fish session or set `backup` to the absolute path of a backup directory you created. Only restore trusted copies you made yourself. Restore checks the exact manifest line, the gzip stream and the archive listing. Only regular files, directories and hard links pass the member-type check. A symbolic link or special file stops recovery before extraction. The helper stops before extraction if the archive is empty, contains only the root folder or warns that either of its two end blocks is missing. A valid gzip stream can still contain an incomplete tar archive. The helper extracts into a fresh `zh-recovery.*` directory under your home and checks the recovered files before reporting success. Page 15 shows how to launch the game against that recovered profile and reload a known save.

```fish
set recovery (fish -N profile-backup.fish restore "$backup" | string collect)
and printf '%s\n' "$recovery"
```

**If recovery stops after extraction**, the error identifies the new folder to inspect. An unrelated folder, an extra enclosing directory, a symbolic link or a special file can fail the profile check. Leave the original backup intact. A recognized profile can still lack a particular save, so confirm the expected file before launching.

### Launch the recovered profile

After a successful restore, stay in the same fish session. Confirm that `recovery` names the freshly extracted directory and contains your expected files. Enter the absolute path of a known working **standalone game AppImage** or **native game executable** when prompted. Use the matching version for the save. Avoid the installer and launcher.

```fish
string match -q '/*' -- "$recovery"; and test -d "$recovery"
and read -P 'Absolute path to game executable: ' engine
and string match -q '/*' -- "$engine"
and test -f "$engine"; and test -x "$engine"
and env ZH_USER_DATA_DIR="$recovery" "$engine"
```

Load a known save, quit, then repeat the launch command starting at `env` in this terminal to relaunch the same copy. Check the save again before changing your main profile.

### Recover an older standalone archive

The helper expects a directory holding both `profile.tar.gz` and `SHA256SUMS`. The single archives made by Revisions 53 and 54 have a different layout. Preserve the original. Do not rename the archive or create a replacement manifest to make it pass.

1. Close the game. Use only a trusted copy of your own archive. Check its SHA-256 against any digest recorded separately at backup time. Stop on a mismatch. A fresh digest alone cannot confirm the old backup.
2. Inspect the complete archive listing. Extract the trusted copy into a new, empty directory private to your account, away from the active profile.
3. Locate the actual profile root by checking for your known save, settings or maps. Set the fish variable `recovery` to that directory’s absolute path for the launch test above.

| Old instructions | Expected profile root after extraction |
| --- | --- |
| [Revision 53, page 26](https://github.com/ryanmusante/zero-hour-reforged-linux-guide/tree/e0d7b89abccc77ad842c76b9f9a8aef64682ef7e) | The inner `Command and Conquer Generals Zero Hour Data` directory |
| [Revision 54, pages 31–32](https://github.com/ryanmusante/zero-hour-reforged-linux-guide/tree/dd5f86b87500f3275dc106dec89234d193c9c29a) | The extraction directory itself when it contains the profile files directly |

## Credits and rights

Revision 58 updates the installation routes, technical reference and backup checks in Ryan Musante’s guide. The guide and backup helper are distributed under Creative Commons Attribution 4.0 International. The embedded Noto Sans, Noto Serif and Noto Sans Mono subsets use the SIL Open Font License. The font notice in LICENSE covers the six original subsets and the same Noto families on pages 20–25. Both license texts are in the combined license file. [LICENSE](LICENSE) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

The cover uses the historical crop and tint of “Dust in the wind,” a U.S. Army photograph by Spc. Brandon Bednarek. DVIDS lists the photograph as public domain. Its use implies no military endorsement. [Photograph and credit](https://www.dvidshub.net/image/457470/dust-wind) · [DVIDS terms](https://www.dvidshub.net/about/copyright)

Reforged is independent of Electronic Arts. Command & Conquer and Generals are EA trademarks. Game assets and other third-party material retain their respective terms. [EA source release](https://github.com/electronicarts/CnC_Generals_Zero_Hour) · [Reforged project](https://github.com/olcayseygan/CnCGeneralsZH-Reforged)
