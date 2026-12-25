# Zero Hour Reforged on CachyOS

**[Open the 25-page guide](Zero_Hour_Reforged_Guide.pdf)** · [Check Linux downloads](#check-a-linux-download) · [CachyOS readiness](#cachyos-host-readiness) · [Back up a profile](#back-up-and-restore-a-profile) · [Changelog](CHANGELOG.md)

Ryan Musante · Revision 59 · Verified 25 December 2026 · 25 pages · `%PDF-1.7` PDF/UA-1

This independent engineering guide covers native x86-64 play on CachyOS with KDE Plasma 6 (Wayland), `fish` 4.x, PipeWire audio and a `chwd`-configured Vulkan driver. The 25-page PDF keeps its illustrated `v4.5.2` walkthrough (`pages 3–7`) while adding dedicated `v6.0.1` and `v5.1.0` routes on [page 16](Zero_Hour_Reforged_Guide.pdf#page=16) and [page 20](Zero_Hour_Reforged_Guide.pdf#page=20). [Pages 21–25](#reading-route) cover profile precedence, staged HD art symlinks, the `v6.0.1` interactive `Hotkeys` board, multiplayer version gates and backup recovery.

You need licensed retail archives for both **Zero Hour** (`INIZH.big`) and the original **Generals** (`Textures.big`). Steam Zero Hour normally bundles the base archives inside `ZH_Generals`. For EA App, The Ultimate Collection or optical disc installs, keep both retail folders accessible when the first-run prompt asks for them. [Project FAQ](https://zerohour.gg/help)

## Choose an installation

```mermaid
flowchart LR
    Backup["1. Close game & run profile-backup.fish backup"] --> Route{"2. Choose CachyOS route"}
    Route -->|"Standalone binary"| App["zero-hour-reforged-6.0.1 AppImage (+ fuse2) or tar.zst"]
    Route -->|"Auto-updating launcher"| Launch["CnCGeneralsZHReforged-2.1.0 AppImage or tar.gz"]
    Route -->|"Pinned source checkout"| Src["git checkout v6.0.1 (d36889b) or v5.1.0 (389d4cb)"]
    App --> Test["3. Validate in isolated ZH_USER_DATA_DIR"]
    Launch --> Test
    Src --> Test
    Test --> Play["4. Confirm named save across restart"]
```

| Goal | Start here |
| --- | --- |
| Play the latest Linux release (`v6.0.1`) | Download the standalone `6.0.1` game AppImage or `.tar.zst` listed under [Check a Linux download](#check-a-linux-download), verify its exact byte count and SHA-256, install `fuse2` (or unpack with `--appimage-extract`) and test in an isolated profile first. |
| Build `v6.0.1` or `v5.1.0` from source | Complete [page 3](Zero_Hour_Reforged_Guide.pdf#page=3). In [Commands.txt](#pdf-attachments) run the [page 16](Zero_Hour_Reforged_Guide.pdf#page=16) checkout block for [`v6.0.1`](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/releases/tag/v6.0.1) (`d36889b2eb759b20be157b1d9f4978cd2dca66b4`) or [`v5.1.0`](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/releases/tag/v5.1.0) (`389d4cb852648d65198c371afe0316c6e014abd2`). |
| Reproduce the illustrated `v4.5.2` walkthrough | Follow [pages 3–7](Zero_Hour_Reforged_Guide.pdf#page=3) for [`v4.5.2`](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/releases/tag/v4.5.2) (`3248db55c8edbf7a3dc4b9ff9e497d9944f0f451`). Keep matching builds for pre-`v6.0.0` replays and legacy saves. |

Close the game and [back up an existing profile](#back-up-and-restore-a-profile) before testing an update. Keep the original installation intact. Running the launcher can overwrite the selected installation in place.

- **Standalone game (`6.0.1`).** Install `extra/fuse2` on CachyOS, then in Dolphin open `Properties › Permissions`, tick **Is executable** on the verified [AppImage](https://docs.appimage.org/introduction/quickstart.html) (or run `chmod +x`), answer both retail folder prompts if asked and verify a named save after restarting.
- **Source build (`v6.0.1`, `v5.1.0` or `v4.5.2`).** Keep profiles, maps and backups outside `build-linux/ZeroHourReforged`. Upstream [`build-posix.sh`](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/d36889b2eb759b20be157b1d9f4978cd2dca66b4/GeneralsMD/Code/Tools/build-posix.sh) deletes and recreates that staging directory on every build. Use a separate clone directory for each tag. The KDE menu helper (`install-desktop-entry.sh`) applies only to staged source builds.

**Version and replay compatibility.** As of 25 December 2026, `releases/latest` on GitHub resolves to [`v6.0.1`](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/releases/tag/v6.0.1) with no binary assets attached on GitHub; binary packages are served from `zerohour.gg`. **`v6.0.0` and `v6.0.1` do not play together** in LAN or online rooms (`v6.0.1` fixes a random-army-pool skirmish exit crash and `A` / arrow key capture on the Hotkeys screen). Version `6.0.1` loads `v5.1.0` skirmish saves (except older random-map seeds) and flags incompatible saves before loading, whereas replays recorded before `v6.0.0` require their original build.

**Options, controls and side-by-side mods in `v6.0.1`.** Version `5.1.0` removed the `v4.5.2` *Red Alert Style* layout (`pages 8` and `10`), and `v6.0.0+` introduces a three-pane `1920×1080` Options screen (`New`, `System`, `Graphics`, `Audio`, `Controls`, `Interface` and `Hotkeys`) with live search, `Look` and `Quality` presets, 106 visual preview cards, `Squad Builds` and `Factory Badge` (with 100-unit queues) under `Options › Interface` and an interactive drawn keyboard that exports dated files into `HotkeyProfiles/`. Version `6.0.0+` also restores side-by-side external mods via `-mod <folder>` and `-modpatch <folder>` (mounting separate faction tabs without modifying retail data, even though `zerohour.gg/help` still displays pre-`6.0.0` FAQ wording). [Upstream changelog](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/d36889b2eb759b20be157b1d9f4978cd2dca66b4/CHANGELOG.md)

Compare the first column of this [read-only tag lookup](https://man.archlinux.org/man/git-ls-remote.1.en) with the four release commit IDs below. Expect one line per tag and stop if any commit differs.

```fish
git ls-remote --tags --refs https://github.com/olcayseygan/CnCGeneralsZH-Reforged.git \
    refs/tags/v4.5.2 refs/tags/v5.1.0 refs/tags/v6.0.0 refs/tags/v6.0.1
```

### Upstream release and simulation benchmark summary

| Tag (UTC date) | Commit SHA | Key engine, UI and Linux milestones |
| --- | --- | --- |
| `v6.0.1` (2026-12-25) | `d36889b2eb759b20be157b1d9f4978cd2dca66b4` | Hotkey capture fix (`A` and arrow keys), random-army skirmish exit fix; rejects `v6.0.0` peers |
| `v6.0.0` (2026-12-24) | `42323ab91b10b5433998d50e447a5723ca7a5ec4` | Side-by-side `-mod` / `-modpatch` tabs, 3-pane Options + drawn `Hotkeys` (`HotkeyProfiles/`), 100-unit queues, 7 languages (adds Arabic), unified Home, Huge–Titanic random maps, multi-core pathfinding; Android withdrawn |
| `v5.1.0` (2026-12-15) | `389d4cb852648d65198c371afe0316c6e014abd2` | Optional host `AI Bonus Income` (human-rate default), `Squad Builds` toggle, *Red Alert Style* removed |
| `v4.5.2` (2026-11-30) | `3248db55c8edbf7a3dc4b9ff9e497d9944f0f451` | Baseline illustrated walkthrough (`pages 3–7`), classic fixed AI income multipliers (`page 9`) |

| Upstream workload (`CHANGELOG.md`, `v5.1.0` → `v6.0.0+`) | Before | In `v6.0.0` / `v6.0.1` | Improvement |
| --- | ---: | ---: | --- |
| `10,000`-unit battle (`8 × 1,250`) simulation rate | `8 steps/s` | `27 steps/s` | `3.38×` toward `30 Hz` target (`~22 → ~50 FPS`, path wait `6.0 → 0.33 s`) |
| `8-Hard-AI` skirmish simulation step (mean / 1,000-step worst) | `12.1 ms` / `204 ms` | `8.4 ms` / `56 ms` | `-30.6%` mean step, `3.64×` lower worst spike |
| `32-Insane-AI` (`AI Bonus Income` on, 13-min mark) | `106 ms` (`31,125` rebuilds) | `55 ms` (`4,518` rebuilds) | `-48.1%` step time, `-85.5%` route-map rebuilds (`11 → 22 FPS`) |
| Random map terrain grid (`8p Extra Large` vs `8p Titanic`) | `672×672` (`451,584` cells) | `1,600×1,600` (`2,560,000` cells) | `5.67×` playable area (`~8.5 GB` RAM on 8-player Titanic) |

### CachyOS host readiness

| Subsystem | Current CachyOS baseline | Required check or package (`page 3`) |
| --- | --- | --- |
| Type-2 AppImage runtime | Ships `fuse3` / `fuse-common` only; direct `.AppImage` launch fails with `dlopen(): error loading libfuse.so.2` | Install `sudo pacman -S --needed fuse2` (`extra/fuse2`), or run `./file.AppImage --appimage-extract` and execute `squashfs-root/AppRun` |
| Desktop & file manager | KDE Plasma 6 on Wayland (`kwin_wayland`) with Dolphin | Right-click AppImage → `Properties › Permissions › Is executable` (or `chmod +x`) |
| Vulkan GPU stack | Managed via [`chwd`](https://wiki.cachyos.org/features/chwd/chwd/) (`amd` `vulkan-radeon`, `intel` `vulkan-intel`, `nvidia-open-dkms` `nvidia-utils`) | Verify physical adapter in `vulkaninfo --summary` (avoid falling back to `llvmpipe`) |
| Firewall (`ufw`) | Enabled by default after [CachyOS post-install setup](https://wiki.cachyos.org/configuration/post_install_setup/) | Scope LAN allowances strictly to interface + peer IP on UDP `8086` and `8088` (`page 11`) |
| Toolchain & audio | `cmake` 4.5.x, `gcc` 16.2.x, GNU `tar` 1.35, PipeWire + WirePlumber | Cleanly satisfies `cmake_minimum_required(VERSION 3.20)` and C17 / C++17–20 targets |

### What the source checks cover

- **Checkout.** In `Commands.txt`, the blocks for [pages 4](Zero_Hour_Reforged_Guide.pdf#page=4) and [16](Zero_Hour_Reforged_Guide.pdf#page=16) verify the exact 40-character commit SHA, `git status --porcelain=v1 --untracked-files=all --ignored=matching` and the absence of `build.local.sh`. Clone each tag into a fresh directory. If you retry a build, inspect terminal output before running any older binary left on disk.
- **Build directory.** Upstream [`build-posix.sh`](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/d36889b2eb759b20be157b1d9f4978cd2dca66b4/GeneralsMD/Code/Tools/build-posix.sh#L34-L74) clears `BUILD` before sourcing `build.local.sh`. Without that override, each checkout builds inside `build-linux` and replaces `build-linux/ZeroHourReforged` during staging. Confirm `build-linux` is not a symbolic link and keep saves, maps and backups outside it.
- **Build tools.** Upstream [`vendor.sh`](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/d36889b2eb759b20be157b1d9f4978cd2dca66b4/GeneralsMD/Code/Tools/vendor.sh) unpacks `.tar.bz2` archives with GNU `tar` and `bzip2`, and [`stage-overlay.sh`](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/d36889b2eb759b20be157b1d9f4978cd2dca66b4/GeneralsMD/Code/Tools/stage-overlay.sh) normalizes overlay text files with `perl` so online sign-in SHA-256 verification matches across platforms. Check `pacman -Q tar bzip2 perl fuse2` after the page 3 transaction.
- **Artwork.** `vendor.sh` validates fetched HD `.big` packs against the live release channel or `art-latest` manifest (`v6.0.1` loads `ReforgedOptionPreviews.big` alongside the core faction, terrain, texture, skin, fracture and neutral packs, retires `ReforgedTurkiye.big` and ignores `ReforgedNormals.big`). Because remote manifests can rotate between builds of the same commit, record archive filenames and SHA-256 digests beside `build-linux/build.log`. Network downloads run before compiler output reaches `build.log`; see the [test record](Zero_Hour_Reforged_Guide.pdf#page=18) and [page 22](Zero_Hour_Reforged_Guide.pdf#page=22).

## Check a Linux download

On 25 December 2026, the main Linux button on the [download page](https://zerohour.gg/download) displays `Linux v6.0.1 · 123 MB` and links to the **launcher** (`CnCGeneralsZHReforged-2.1.0-x86_64.AppImage`), while the standalone **game** packages carry version **`6.0.1`** under `/download/linux/`. Verify both the exact byte count and the SHA-256 digest before enabling execution. Use the standalone game binary for the [isolated recovery test](#launch-the-recovered-profile).

| Program | Filename on 25 December 2026 | Direct URL | Bytes |
| --- | --- | --- | ---: |
| Game (`6.0.1`) | `zero-hour-reforged-6.0.1-x86_64.AppImage` | [AppImage](https://zerohour.gg/download/linux/zero-hour-reforged-6.0.1-x86_64.AppImage) | 109,723,585 |
| Game (`6.0.1`) | `zero-hour-reforged-6.0.1-linux-x86_64.tar.zst` | [tar.zst](https://zerohour.gg/download/linux/zero-hour-reforged-6.0.1-linux-x86_64.tar.zst) | 269,664,247 |
| Launcher (`2.1.0`) | `CnCGeneralsZHReforged-2.1.0-x86_64.AppImage` | [AppImage](https://zerohour.gg/download/launcher-linux/CnCGeneralsZHReforged-2.1.0-x86_64.AppImage) | 129,377,310 |
| Launcher (`2.1.0`) | `CnCGeneralsZHReforged-2.1.0-x64.tar.gz` | [tar.gz](https://zerohour.gg/download/launcher-linux/CnCGeneralsZHReforged-2.1.0-x64.tar.gz) | 121,946,085 |

<details>
<summary>Compare a downloaded file with the observed 25 December 2026 (and 16 December 2026) SHA-256 values</summary>

The four live downloads matched these exact byte counts and SHA-256 digests when stream-verified on 25 December 2026. The publisher supplies no SHA-256 values on `zerohour.gg/download`; a match confirms byte-for-byte identity with the audited files. If the filename, size or digest differs, verify upstream release announcements before executing the file.

```fish
read -P 'Absolute path to the downloaded file: ' download
and string match -q '/*' -- "$download"
and test -f "$download"
and stat --format='%s bytes' -- "$download"
and sha256sum -- "$download"
```

Observed 25 December 2026 digests (`v6.0.1` game and `2.1.0` launcher):

```text
b136f9dae8604610270e3e32e0c2512196c8906fee805a0a39e18784587b27b8  zero-hour-reforged-6.0.1-x86_64.AppImage
13c2864f3cdb6ddc62e06b2a66bb105b7f8c66f148d06f7d0df462bcb13fff6f  zero-hour-reforged-6.0.1-linux-x86_64.tar.zst
a37d1b9ac1565b32f272b2ee7f0db4087750cb7a2b659af2251f1fb374ee4ec9  CnCGeneralsZHReforged-2.1.0-x86_64.AppImage
b3d964913c421b7c4e053d6e1034959b3197bb4ccc724455a3917b49978e707d  CnCGeneralsZHReforged-2.1.0-x64.tar.gz
```

Historical 16 December 2026 digests (`v5.1.0` game: `99,854,840` and `248,547,009` bytes; `2.0.9` launcher: `129,492,100` and `122,673,485` bytes) retained for rollback verification:

```text
873467cbda1a6f019e4f86a8d51a0e262265cae46c339fe12a7f5da953df7867  zero-hour-reforged-5.1.0-x86_64.AppImage
964903c500c91a56635964aa32efcf5598153b357fbfc38c2a87f350aa82c987  zero-hour-reforged-5.1.0-linux-x86_64.tar.zst
a3458ee4b40c77432259bc7be7e426e79631dc42d7a9e0cdb943a8b1470d0235  CnCGeneralsZHReforged-2.0.9-x86_64.AppImage
717ac812d51e9384cd43e0a48899b82c0b89df533186b221e916a4832982bab0  CnCGeneralsZHReforged-2.0.9-x64.tar.gz
```

</details>

### If the game asks for data again

For `v6.0.1` and `v5.1.0`, select the **Zero Hour** folder containing `INIZH.big`. If a second prompt asks for **Generals**, select the folder containing `Textures.big` (check `ZH_Generals` inside the Steam Zero Hour installation first). Upstream [folder resolution](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/d36889b2eb759b20be157b1d9f4978cd2dca66b4/docs/configuration.md) evaluates an explicit `-root` argument before the remembered `GameRoot` and `GeneralsRoot` entries inside `Registry.ini` in the active profile. A fresh `ZH_USER_DATA_DIR` starts without remembered paths.

The [page 5 override](Zero_Hour_Reforged_Guide.pdf#page=5) checks for a readable, nonempty `INIZH.big` marker matching exact Linux filename case. Omit `-root` when Zero Hour and Generals live in separate directories so interactive discovery can record both roots cleanly.

### Launcher privacy

The [project’s privacy notice](https://zerohour.gg/privacy) (updated 4 December 2026) states that disabling **Send play data** turns off session and launcher error telemetry, while crash and multiplayer desync mismatch reports remain active.

## Package contents

Keep these five files together in the same directory.

| File | Mode | Purpose |
| --- | :---: | --- |
| [Zero_Hour_Reforged_Guide.pdf](Zero_Hour_Reforged_Guide.pdf) | `0644` | 25-page `%PDF-1.7` ISO 14289-1 PDF/UA-1 engineering guide with 18 vector diagrams and charts, 24-check test sheet and embedded `Commands.txt` + `Sources.txt` |
| [README.md](README.md) | `0644` | Installation routing, live download digests, CachyOS readiness, Mermaid diagrams and profile recovery runbook |
| [LICENSE](LICENSE) | `0644` | Creative Commons Attribution 4.0 International license for the guide and helper plus SIL Open Font License 1.1 notices for the six embedded Noto font subsets |
| [CHANGELOG.md](CHANGELOG.md) | `0644` | Keep a Changelog 1.1.0 revision history (`Revisions 52–59`), edition comparison, verification matrix and historical SHA-256 ledger |
| [profile-backup.fish](profile-backup.fish) | `0755` | Audited `fish` utility (`path`, `backup`, `restore`, `--self-test`, `--help`, `--version`) for locating, archiving and restoring profiles |

## Reading route

| Pages | Task |
| --- | --- |
| [1–2](Zero_Hour_Reforged_Guide.pdf#page=1) | Choose a route from the cover. The contents page links every chapter, all five numbered figures and the worked examples. |
| [3–7](Zero_Hour_Reforged_Guide.pdf#page=3) | Prepare CachyOS (`fuse2`, `chwd` Vulkan, PipeWire, build tools), verify the Git tag, compile the engine, locate retail `.big` archives, trace file priority (Figure 01) and run a first skirmish. |
| [8–10](Zero_Hour_Reforged_Guide.pdf#page=8) | Navigate the `v6.0.1` three-pane Options rail, compare `v4.5.2` vs `v5.1.0+` AI economy and benchmarks, read the 990-second day/night sight graph (Figure 02) and locate the active Linux profile. |
| [11–13](Zero_Hour_Reforged_Guide.pdf#page=11) | Scope `ufw` rules for LAN UDP `8086` / `8088`, inspect the online server directory (`zerohour.gg/api/online/servers`), stage optional HD `.big` packs and mount side-by-side external mods with `-mod` and `-modpatch`. |
| [14–17](Zero_Hour_Reforged_Guide.pdf#page=14) | Run launch switches, deterministic observer replays and isolated CTest passes, back up and restore profiles, maintain separate `v6.0.1` / `v5.1.0` / `v4.5.2` builds and diagnose startup faults (Figure 04). |
| [18–19](Zero_Hour_Reforged_Guide.pdf#page=18) | Record results across the 24-check verification matrix (`page 18`) and review primary sources, test coverage and physical workstation boundaries (`page 19`). |
| [20](Zero_Hour_Reforged_Guide.pdf#page=20) | Compare `6.0.1` standalone downloads against launcher `2.1.0` (Figure 05), enable `fuse2` + Dolphin execution and answer both retail folder prompts. |
| [21](Zero_Hour_Reforged_Guide.pdf#page=21) | Trace `$ZH_USER_DATA_DIR` → `$XDG_DATA_HOME` → `~/.local/share` precedence to locate a missing save. |
| [22](Zero_Hour_Reforged_Guide.pdf#page=22) | Audit `share/zero-hour-reforged/overlay` symlinks with `find -L` before moving or deleting a source checkout. |
| [23](Zero_Hour_Reforged_Guide.pdf#page=23) | Configure the `v6.0.1` interactive drawn `Hotkeys` keyboard, `HotkeyProfiles/` exports, `Squad Builds` and `Factory Badge`. |
| [24](Zero_Hour_Reforged_Guide.pdf#page=24) | Isolate LAN UDP firewall drops, `v6.0.0` vs `v6.0.1` version mismatches, modified overlay rejections and `-mod` ordering discrepancies. |
| [25](Zero_Hour_Reforged_Guide.pdf#page=25) | Distinguish `profile-backup.fish` backup folders from older Revision 53 and 54 standalone `.tar.gz` archives. |

## PDF attachments

Both embedded text attachments match **Revision 59** of the **25-page edition**. Its **Attachments** panel contains `Commands.txt` (60 syntax-checked `fish` blocks organized by page plus Sections A–F) and `Sources.txt` (128 numbered primary references). Pick the block matching your page and run its lines sequentially. GPU driver packages are hardware-specific alternatives (`chwd` manages them automatically on CachyOS), and firewall or KDE menu edits should be run only when making those specific system changes.

Search for **EXTENDED REFERENCE** near the end of `Commands.txt` for deep operational checks preserved from earlier long-form editions:

| Section | Tasks |
| --- | --- |
| A | Inspect Vulkan hardware, capture build logs, cap parallel Ninja jobs on 16 GB systems and isolate development checkouts. |
| B | Match retail archive layouts across Steam, EA App and discs plus shared KDE `.desktop` launcher entries. |
| C | Compare display presets, configure `v6.0.1` `HotkeyProfiles/` exports and select built-in or `-mod` game modes. |
| D | Inspect shader and map caches, compare staged HD `.big` packs across machines and separate LAN from relay failures. |
| E | Reference CLI switches (`-mod`, `-modpatch`, `-language`, `-seed`, `-replay`, `-headless`) and bounded CTest runs. |
| F | Package a clean bug report while stripping private paths, account tokens and IP addresses. |

With `poppler` installed on CachyOS, list the embedded files and document metadata from the extracted folder:

```fish
pdfdetach -list Zero_Hour_Reforged_Guide.pdf
pdfinfo Zero_Hour_Reforged_Guide.pdf
```

Extract both embedded text files into a fresh directory inside your current working folder:

```fish
set companions (mktemp -d -- "$PWD/guide-notes.XXXXXXXX" | string collect)
and pdfdetach -savefile Commands.txt -o "$companions/Commands.txt" Zero_Hour_Reforged_Guide.pdf
and pdfdetach -savefile Sources.txt -o "$companions/Sources.txt" Zero_Hour_Reforged_Guide.pdf
and printf '%s\n' "$companions"
```

## Verify the download

Before unpacking a downloaded repository or bundle ZIP, inspect its member list and test archive integrity from an absolute path. Expect the single `zero-hour-reforged-linux-guide-main/` root folder containing the five files above.

```fish
read -P 'Absolute ZIP path: ' archive
and string match -q '/*' -- "$archive"
and test -f "$archive"
and unzip -Z1 "$archive"
and unzip -t "$archive"
```

Inside the extracted `zero-hour-reforged-linux-guide-main` directory, verify all four companion files against the Revision 59 SHA-256 manifest:

```fish
printf '%s\n' \
    '2594a965de60bf842b382e7debdfaf422ddbd2dd7b2f57aacc54206fb1a3681a  Zero_Hour_Reforged_Guide.pdf' \
    'c0efd641d3974f0e582b9463d84819d2526fd85af2a5753cc23bb5807a219476  profile-backup.fish' \
    '3f91aff896c2356492501d5d213f564513088f63ac4cb7df276b4a50df9f5ac4  CHANGELOG.md' \
    'a76f0ebbf35b00596d8302da5b8727296f487e4ddf619afd816fafbc88ae987c  LICENSE' | sha256sum --check --strict -
```

Expected output:

```text
Zero_Hour_Reforged_Guide.pdf: OK
profile-backup.fish: OK
CHANGELOG.md: OK
LICENSE: OK
```

## Back up and restore a profile

```mermaid
flowchart TD
    Env["Resolve profile path: ZH_USER_DATA_DIR -> XDG_DATA_HOME -> ~/.local/share"] --> Gate1["Reject trailing backslash, symlinks, FIFOs & unrecognized folders"]
    Gate1 -->|"backup"| Tar["Create mode-0700 ~/zh-backups/TIMESTAMP.XXXXXX with xattrs & TAR_OPTIONS/GZIP cleared"]
    Tar --> Diff["Verify live match via tar --diff & write single-line SHA256SUMS"]
    Gate1 -->|"restore BACKUP_DIR"| Check["Reject symlinked dir, verify strict SHA256SUMS, gzip -t & GNU tar 1.34/1.35 EOF blocks"]
    Check --> Audit["Audit member types (regular files, dirs & hard links only) before extraction"]
    Audit --> Extract["Extract into mode-0700 ~/zh-recovery.XXXXXXXX & re-verify profile markers"]
```

After the first game run creates the profile, quit the game completely. Run `profile-backup.fish` as your normal desktop user with the exact same exported profile variables (`ZH_USER_DATA_DIR` or `XDG_DATA_HOME`) used to launch the game. Passing `fish -N` skips interactive startup files so greeting text cannot pollute captured paths. Use forward slashes in custom paths: upstream [`EarlyOptions.h`](https://github.com/olcayseygan/CnCGeneralsZH-Reforged/blob/d36889b2eb759b20be157b1d9f4978cd2dca66b4/GeneralsMD/Code/GameEngine/Include/Common/EarlyOptions.h) strips trailing backslashes, whereas Linux treats `\` as a literal filename character, so the helper halts on that ambiguity. If an older launcher passed a relative `ZH_USER_DATA_DIR`, check under both the launch working directory and the retail root ([page 21](Zero_Hour_Reforged_Guide.pdf#page=21)).

```fish
fish -N profile-backup.fish path
```

You can also run the helper’s built-in 15-check clean-room verification suite at any time (it uses a disposable `/tmp` directory and never touches live profiles):

```fish
fish -N profile-backup.fish --self-test
```

For the staged HD artwork inventory on [page 13](Zero_Hour_Reforged_Guide.pdf#page=13), `fish -N profile-backup.fish path --null` emits a NUL-terminated path safe for arbitrary directory names. The helper requires `fish`, GNU `coreutils`, GNU `findutils`, GNU `diffutils` (`cmp`), GNU `tar` (`1.34` or `1.35+` with `--xattrs`) and `gzip`. On GNU `tar` 1.35+ it enforces `--warning=missing-zero-blocks`; on GNU `tar` 1.34 it parses `--block-number` listings to reject missing or lone trailing zero blocks before extraction.

| Check | What to expect |
| --- | --- |
| Profile recognition | Confirms at least one known marker (`Options.ini`, `Registry.ini`, `Hotkeys*.ini`, `GameSpyLogin.ini`, `Skirmish.ini` or `Save/`, `Replays/`, `ReforgedArt/`, `HotkeyProfiles/` or `Maps/*/*.map`) on both backup and restore. |
| Live source comparison | Runs GNU `tar --diff` against the source folder before writing `SHA256SUMS`. Keep the game closed until the backup directory path prints. |
| Safety halts | Any symbolic link (including a symlinked backup directory), socket, FIFO, device node, inherited `TAR_OPTIONS` / `GZIP` hazard or tar warning halts execution before data can be overwritten. |
| Extended metadata | Preserves nanosecond timestamps and Linux `user.*` extended attributes when restored onto an xattr-capable Linux filesystem (`ext4`, `btrfs`, `xfs`). |

Create a verified backup and copy the **entire printed directory** (`profile.tar.gz` together with its single-line `SHA256SUMS` manifest) to separate storage. Keep backup folders private (`0700`) because `Registry.ini` or online login files can hold active session tokens.

```fish
set backup (fish -N profile-backup.fish backup | string collect)
and printf '%s\n' "$backup"
```

To test restoration without touching your active profile, pass the backup directory to `restore`. It validates the directory, checks `SHA256SUMS` and `gzip -t`, inspects every tar header and end-of-archive zero block before extraction, unpacks into a fresh `~/zh-recovery.XXXXXXXX` folder (`0700`) and verifies the recovered profile tree:

```fish
set recovery (fish -N profile-backup.fish restore "$backup" | string collect)
and printf '%s\n' "$recovery"
```

### Launch the recovered profile

In the same `fish` session, confirm `recovery` points to the newly created `~/zh-recovery.*` directory, then supply the absolute path to your matching **standalone game AppImage** or **staged native executable** (not the auto-updating launcher):

```fish
string match -q '/*' -- "$recovery"; and test -d "$recovery"
and read -P 'Absolute path to game executable: ' engine
and string match -q '/*' -- "$engine"
and test -f "$engine"; and test -x "$engine"
and env ZH_USER_DATA_DIR="$recovery" "$engine"
```

Load a known save, exit cleanly to desktop, rerun the `env ZH_USER_DATA_DIR="$recovery" "$engine"` line once more and confirm the save still loads before retiring or replacing your primary profile.

### Recover an older standalone archive

`profile-backup.fish restore` requires a helper-created directory containing both `profile.tar.gz` and `SHA256SUMS`. Single `.tar.gz` files created under Revisions 53 and 54 use an older layout—keep the original file untouched and do not fabricate a manifest to force `restore` to accept it.

1. Quit the game and verify the standalone `.tar.gz` against the SHA-256 digest recorded when you originally created it.
2. Inspect `tar -tvzf` in full (confirming no absolute paths, `..` segments, symlinks or device nodes), then extract into a fresh `0700` temporary folder outside your live profile.
3. Locate the inner profile root containing `Options.ini` or `Save/` and assign its absolute path to `recovery` for the isolated launch check above.

| Old instructions | Expected profile root after extraction |
| --- | --- |
| [Revision 53, page 26](https://github.com/ryanmusante/zero-hour-reforged-linux-guide/tree/e0d7b89abccc77ad842c76b9f9a8aef64682ef7e) | The inner `Command and Conquer Generals Zero Hour Data` directory |
| [Revision 54, pages 31–32](https://github.com/ryanmusante/zero-hour-reforged-linux-guide/tree/dd5f86b87500f3275dc106dec89234d193c9c29a) | The extraction directory itself when it holds the profile files directly |

## Credits and rights

Revision 59 updates the upstream `v6.0.1` coverage, CachyOS host checks, vector engineering schematics and profile backup verification in Ryan Musante’s guide. The guide and `profile-backup.fish` helper are distributed under Creative Commons Attribution 4.0 International. The six embedded Noto Sans, Noto Serif and Noto Sans Mono font subsets are distributed under the SIL Open Font License 1.1. Full license texts and font copyright notices appear in [LICENSE](LICENSE) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

The cover retains the historical crop and tint of “Dust in the wind,” a public-domain U.S. Army photograph by Spc. Brandon Bednarek distributed via DVIDS; its appearance implies no military or Department of Defense endorsement. [Photograph and credit](https://www.dvidshub.net/image/457470/dust-wind) · [DVIDS terms](https://www.dvidshub.net/about/copyright)

Zero Hour Reforged is an independent community engine project unaffiliated with Electronic Arts. Command & Conquer and Generals are trademarks of Electronic Arts Inc., and retail game archives and third-party mods retain their respective licenses. [EA GPLv3 source release](https://github.com/electronicarts/CnC_Generals_Zero_Hour) · [Reforged repository](https://github.com/olcayseygan/CnCGeneralsZH-Reforged)
