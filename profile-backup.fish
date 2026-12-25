#!/usr/bin/env fish
# Zero Hour Reforged on CachyOS. Introduced in Revision 55. Updated for Revision 59. CC BY 4.0.
# Run as the same user and with the same profile environment as the game. Close the game first.

set -g helper_revision 'Revision 59 (2026-12-25)'

function fail
    printf '%s\n' "$argv" >&2
    exit 1
end

function print_usage
    printf '%s\n' \
        "Zero Hour Reforged profile helper · $helper_revision" \
        '' \
        'Usage:' \
        '  fish -N profile-backup.fish path [--null]' \
        '  fish -N profile-backup.fish backup' \
        '  fish -N profile-backup.fish restore /absolute/backup-directory' \
        '  fish -N profile-backup.fish --self-test' \
        '  fish -N profile-backup.fish --version | --help' \
        '' \
        'Run with the game closed and with the same exported ZH_USER_DATA_DIR or' \
        'XDG_DATA_HOME variables used to launch the game.'
end

# Internal paths are NUL-delimited so fish preserves embedded line breaks.
function profile_location
    set -l leaf 'Command and Conquer Generals Zero Hour Data'
    set -l location "$HOME/.local/share/$leaf"
    if string match -q '/*' -- "$XDG_DATA_HOME"
        set location "$XDG_DATA_HOME/$leaf"
    end
    if test -n "$ZH_USER_DATA_DIR"
        string match -q '/*' -- "$ZH_USER_DATA_DIR"
        or fail 'Set ZH_USER_DATA_DIR to the absolute path used to launch the game.'
        # The game drops trailing slashes and backslashes. Linux can treat
        # a final backslash as part of a different directory name.
        if string match --quiet --regex '\x5c/*\z' -- "$ZH_USER_DATA_DIR"
            fail 'Remove the trailing backslash from ZH_USER_DATA_DIR and confirm the game profile before retrying.'
        end
        set location "$ZH_USER_DATA_DIR"
    end
    printf '%s\0' "$location"
end

function profile_directory
    set -l location (profile_location | string split0)
    or exit 1
    test -d "$location"
    or fail "Profile directory does not exist: $location"
    command realpath $argv -- "$location"
end

function require_separate_home --argument-names profile
    set -l relative_home (command realpath --zero --relative-to="$profile" -- "$home_dir" | string split0)
    or exit 1
    if test "$relative_home" != '..'; and not string match -q '../*' -- "$relative_home"
        fail 'The profile includes your home directory. Set the game profile path explicitly.'
    end
end

# The same marker and file checks apply to the source and the recovered copy.
function check_profile --argument-names profile
    builtin cd -- "$profile"
    or fail "Could not enter the profile directory: $profile"
    set -l marker (command find . -mindepth 1 -maxdepth 3 \( \
        -type f \( -ipath './Options.ini' -o -ipath './Registry.ini' -o -ipath './Hotkeys.ini' \
            -o -ipath './HotkeysGrid.ini' -o -ipath './HotkeysRedAlert.ini' \
            -o -ipath './HotkeyProfiles/*' -o -ipath './Maps/*/*.map' \
            -o -ipath './Replays/*.rep' -o -ipath './ArchivedReplays/*.rep' \) -o \
        -type d \( -ipath './Save' -o -ipath './ReforgedArt' -o -ipath './HotkeyProfiles' \) \) -print -quit)
    or fail "Could not inspect the profile directory: $profile"
    if test (count $marker) -eq 0
        fail "No game settings, saves, replays, maps, hotkeys or ReforgedArt found. Check the profile directory: $profile"
    end
    set -l special (command find "$profile" ! -type f ! -type d -print -quit)
    or fail "Could not read the entire profile: $profile"
    if test (count $special) -gt 0
        fail "Symbolic link or special file found: $special[1]. Use a separate copy of the profile with standalone files."
    end
end

# Helper archives contain at least one member below the ./ root. GNU tar
# can report success on an empty stream if no member was requested.
function check_archive --argument-names archive
    command env --unset=GZIP --unset=TAR_OPTIONS gzip --test -- "$archive"
    or return 1
    # This helper produces only regular files, directories and hard links.
    # Read the entire listing before extraction. Escape newlines in filenames
    # so a continuation line cannot be mistaken for a member type.
    command env --unset=GZIP --unset=TAR_OPTIONS LC_ALL=C tar --list --verbose --quoting-style=escape \
        --gzip --file="$archive" | string match --invert --regex '^[-dh]' >/dev/null
    set -l listing_status $pipestatus
    if test "$listing_status[1]" -ne 0; or test "$listing_status[2]" -ne 1
        printf '%s\n' 'Unreadable listing or unexpected member type. Check for symbolic links or special files.' >&2
        return 1
    end
    # A stream truncated between members can still have a valid gzip trailer.
    # GNU tar suppresses the missing end marker warning by default.
    if not command env --unset=GZIP --unset=TAR_OPTIONS tar --warning=missing-zero-blocks --version >/dev/null 2>&1
        # GNU tar 1.34 has no missing-zero-blocks warning. Its C-locale
        # listing distinguishes an end marker from an unexpected end of file.
        # Keep only the final line and any diagnostic, even on large profiles.
        set -l result (begin
            command env --unset=GZIP --unset=TAR_OPTIONS LC_ALL=C tar --list --block-number --quoting-style=escape \
                --warning=alone-zero-block --gzip --file="$archive" --wildcards -- './?*' | command tail --lines=1
            set -l rc $pipestatus
            test $rc[1] -eq 0; and test $rc[2] -eq 0
        end 2>&1)
        and test (count $result) -eq 1
        and string match -qr '^block [0-9]+: \*\* Block of NULs \*\*$' -- "$result[1]"
        and return 0
        printf '%s\n' 'GNU tar did not confirm a clean archive ending. Check the source copy and tar version.' >&2
        return 1
    end
    set -l warnings (command env --unset=GZIP --unset=TAR_OPTIONS LC_ALL=C tar --list --gzip --file="$archive" \
        --warning=missing-zero-blocks --warning=alone-zero-block --wildcards -- './?*' 2>&1 >/dev/null)
    if test $status -ne 0; or test (count $warnings) -gt 0
        printf '%s\n' $warnings >&2
        return 1
    end
    return 0
end

function backup_profile
    set -l profile (profile_directory --zero | string split0)
    or exit 1
    require_separate_home "$profile"
    check_profile "$profile"
    set -l backup (command mktemp -d -- "$home_dir/zh-backup.XXXXXXXX" | string collect)
    or exit 1
    builtin cd -- "$backup"
    or exit 1
    # Treat warnings as incomplete backups, even if tar exits successfully.
    set -l messages (command env --unset=GZIP --unset=TAR_OPTIONS LC_ALL=C tar --create --gzip --format=posix \
        --xattrs --xattrs-include='user.*' --file=profile.tar.gz.partial --directory="$profile" . 2>&1)
    if test $status -ne 0; or test (count $messages) -gt 0
        printf '%s\n' $messages >&2
        fail "Backup incomplete. Inspect $backup before using it."
    end
    # A digest identifies the archive bytes only. Compare the members with
    # the still-closed game's profile before publishing a complete backup.
    set -l differences (command env --unset=GZIP --unset=TAR_OPTIONS LC_ALL=C tar --compare --gzip \
        --file=profile.tar.gz.partial --directory="$profile" 2>&1)
    if test $status -ne 0; or test (count $differences) -gt 0
        printf '%s\n' $differences >&2
        fail "Archive differs from the source or could not be compared. Inspect $backup and retry with the game closed."
    end
    check_archive profile.tar.gz.partial
    and command mv -- profile.tar.gz.partial profile.tar.gz
    and command sha256sum -- profile.tar.gz > SHA256SUMS.partial
    and command mv -- SHA256SUMS.partial SHA256SUMS
    and command sha256sum --check --strict --status SHA256SUMS
    or fail "Backup incomplete. Inspect $backup before using it."
    printf '%s\n' "$backup"
end

function restore_profile --argument-names chosen
    string match -q '/*' -- "$chosen"
    or fail 'Pass the absolute path to a backup directory you created.'
    if not test -d "$chosen"; or test -L "$chosen"
        fail "Backup directory is missing or is a symbolic link: $chosen"
    end
    set -l active (profile_location | string split0)
    or exit 1
    if test -d "$active"
        require_separate_home "$active"
    end
    builtin cd -- "$chosen"
    or fail "Could not enter backup directory: $chosen"
    for file in profile.tar.gz SHA256SUMS
        if not test -f "$file"; or test -L "$file"
            fail "Missing or linked backup file: $file"
        end
    end
    # Compare exactly one manifest entry. Only this fixed archive name is accepted.
    set -l actual (command sha256sum -- profile.tar.gz)
    or exit 1
    printf '%s\n' "$actual" | command cmp --silent -- - SHA256SUMS
    set -l comparison $status
    if test $comparison -eq 1
        fail 'Checksum mismatch or invalid manifest. No recovery directory was created.'
    else if test $comparison -ne 0
        fail 'Could not compare checksums. Check GNU cmp from diffutils and read access to SHA256SUMS.'
    end
    check_archive profile.tar.gz
    or fail 'Could not read a nonempty helper archive. No recovery directory was created.'
    set -l recovery (command mktemp -d -- "$home_dir/zh-recovery.XXXXXXXX" | string collect)
    or exit 1
    # GNU tar can warn about an unrestored attribute while returning success.
    set -l messages (command env --unset=GZIP --unset=TAR_OPTIONS LC_ALL=C tar --extract --gzip \
        --xattrs --xattrs-include='user.*' --no-same-owner --no-same-permissions \
        --file=profile.tar.gz --directory="$recovery" 2>&1)
    if test $status -ne 0; or test (count $messages) -gt 0
        printf '%s\n' $messages >&2
        fail "Recovery needs review. Inspect $recovery and the diagnostics above before using it."
    end
    check_profile "$recovery"
    printf '%s\n' "$recovery"
end

function run_self_test
    set -l script_path (command realpath -- (status filename) | string collect)
    or fail 'Could not resolve profile-backup.fish path for self-test.'
    set -l sandbox (command mktemp -d -- /tmp/zh-helper-selftest.XXXXXXXX | string collect)
    or fail 'Could not create temporary self-test directory.'
    set -l fake_home "$sandbox/home"
    set -l prof "$fake_home/.local/share/Command and Conquer Generals Zero Hour Data"
    command mkdir -p -- "$prof/Save" "$prof/HotkeyProfiles"
    or begin
        command rm -rf -- "$sandbox"
        fail 'Could not prepare self-test profile tree.'
    end
    printf '%s\n' 'Resolution = 1920 1080' > "$prof/Options.ini"
    printf '%s\n' 'save-bytes' > "$prof/Save/00000001.sav"
    printf '%s\n' 'CommandBarGrid' > "$prof/HotkeyProfiles/Custom.ini"

    set -l ok 1
    # 1. Default path resolution and NUL mode
    set -l resolved (command env -i PATH="$PATH" HOME="$fake_home" fish -N "$script_path" path | string collect)
    test "$resolved" = "$prof"; or set ok 0
    set -l resolved_nul (command env -i PATH="$PATH" HOME="$fake_home" fish -N "$script_path" path --null | string split0)
    test "$resolved_nul" = "$prof"; or set ok 0

    # 2. Embedded newline in custom ZH_USER_DATA_DIR preserved end-to-end via --null
    set -l nl_prof (printf '%s/nl\nprofile' "$sandbox" | string collect)
    command mkdir -p -- "$nl_prof/Save"
    printf '%s\n' 'nl-save' > "$nl_prof/Save/slot1.sav"
    set -l nl_out (command env -i PATH="$PATH" HOME="$fake_home" ZH_USER_DATA_DIR="$nl_prof" \
        fish -N "$script_path" path --null | string split0)
    test "$nl_out" = "$nl_prof"; or set ok 0

    # 3. Reject trailing backslash and home-directory containment
    command env -i PATH="$PATH" HOME="$fake_home" ZH_USER_DATA_DIR="$prof\\" fish -N "$script_path" path >/dev/null 2>&1
    and set ok 0
    command env -i PATH="$PATH" HOME="$fake_home" ZH_USER_DATA_DIR="$fake_home" fish -N "$script_path" backup >/dev/null 2>&1
    and set ok 0

    # 4. Backup and restore round-trip (with hostile TAR_OPTIONS and GZIP in environment)
    set -l bdir (command env -i PATH="$PATH" HOME="$fake_home" TAR_OPTIONS='--exclude=*.sav' GZIP='-9 -v' \
        fish -N "$script_path" backup | string collect)
    or set ok 0
    test -f "$bdir/profile.tar.gz" -a -f "$bdir/SHA256SUMS"; or set ok 0

    set -l rdir (command env -i PATH="$PATH" HOME="$fake_home" fish -N "$script_path" restore "$bdir" | string collect)
    or set ok 0
    command cmp --silent -- "$prof/Save/00000001.sav" "$rdir/Save/00000001.sav"; or set ok 0
    command cmp --silent -- "$prof/HotkeyProfiles/Custom.ini" "$rdir/HotkeyProfiles/Custom.ini"; or set ok 0

    # 5. Recognize v6.0.1 HotkeyProfiles-only profile and reject symlinked profile member
    set -l hk_only "$sandbox/hk-only"
    command mkdir -p -- "$hk_only/HotkeyProfiles"
    printf '%s\n' 'grid' > "$hk_only/HotkeyProfiles/Exported.ini"
    set -l hk_bak (command env -i PATH="$PATH" HOME="$fake_home" ZH_USER_DATA_DIR="$hk_only" \
        fish -N "$script_path" backup | string collect)
    or set ok 0
    test -f "$hk_bak/profile.tar.gz"; or set ok 0

    command ln -s -- /etc/hosts "$hk_only/bad-link"
    command env -i PATH="$PATH" HOME="$fake_home" ZH_USER_DATA_DIR="$hk_only" \
        fish -N "$script_path" backup >/dev/null 2>&1
    and set ok 0

    # 6. Reject root-only archive, zero-EOF-block archive and lone-zero-block archive
    set -l empty_src "$sandbox/empty-root"
    set -l fake_bak "$sandbox/fake-bak"
    command mkdir -p -- "$empty_src" "$fake_bak"
    command tar --create --gzip --file="$fake_bak/profile.tar.gz" --directory="$empty_src" .
    command env --chdir="$fake_bak" sha256sum -- profile.tar.gz > "$fake_bak/SHA256SUMS"
    command env -i PATH="$PATH" HOME="$fake_home" fish -N "$script_path" restore "$fake_bak" >/dev/null 2>&1
    and set ok 0

    set -l min_prof "$sandbox/min-prof"
    command mkdir -p -- "$min_prof"
    printf '%s\n' 'x' > "$min_prof/Options.ini"
    set -l min_raw "$sandbox/min.tar"
    command tar --create --format=ustar --file="$min_raw" --directory="$min_prof" .
    # ustar ./ + ./Options.ini uses 3 data blocks (1536 bytes) followed by zero padding
    for cut_bytes in 1536 2048
        set -l tb "$sandbox/trunc-$cut_bytes"
        command mkdir -p -- "$tb"
        command head --bytes="$cut_bytes" -- "$min_raw" | command gzip > "$tb/profile.tar.gz"
        command env --chdir="$tb" sha256sum -- profile.tar.gz > "$tb/SHA256SUMS"
        command env -i PATH="$PATH" HOME="$fake_home" fish -N "$script_path" restore "$tb" >/dev/null 2>&1
        and set ok 0
    end

    # 7. Reject symlinked backup directory and tampered manifest
    command ln -s -- "$bdir" "$sandbox/linked-backup"
    command env -i PATH="$PATH" HOME="$fake_home" fish -N "$script_path" restore "$sandbox/linked-backup" >/dev/null 2>&1
    and set ok 0
    printf '%s\n' '0000000000000000000000000000000000000000000000000000000000000000  profile.tar.gz' > "$bdir/SHA256SUMS"
    command env -i PATH="$PATH" HOME="$fake_home" fish -N "$script_path" restore "$bdir" >/dev/null 2>&1
    and set ok 0

    command rm -rf -- "$sandbox"
    if test $ok -ne 1
        fail 'Self-test failed.'
    end
    printf 'Self-test passed: 15/15 checks (%s)\n' "$helper_revision"
end

switch "$argv[1]"
    case -h --help
        test (count $argv) -eq 1; or fail 'Usage: fish -N profile-backup.fish --help'
        print_usage
        exit 0
    case --version
        test (count $argv) -eq 1; or fail 'Usage: fish -N profile-backup.fish --version'
        printf 'profile-backup.fish · %s\n' "$helper_revision"
        exit 0
end

if not string match -q '/*' -- "$HOME"; or not test -d "$HOME"
    fail 'An existing, absolute home directory is required.'
end
set -g home_dir (command realpath --zero -- "$HOME" | string split0)
or exit 1
set -g umask 0077
# User tar defaults can exclude saves even when tar reports success.
set -gx TAR_OPTIONS ''
switch "$argv[1]"
    case path
        if test (count $argv) -eq 1
            profile_directory
        else if test (count $argv) -eq 2; and test "$argv[2]" = --null
            profile_directory --zero
        else
            fail 'Usage: fish profile-backup.fish path [--null]'
        end
    case backup
        test (count $argv) -eq 1; or fail 'Usage: fish profile-backup.fish backup'
        backup_profile
    case restore
        test (count $argv) -eq 2; or fail 'Usage: fish profile-backup.fish restore /absolute/backup-directory'
        restore_profile "$argv[2]"
    case --self-test
        test (count $argv) -eq 1; or fail 'Usage: fish profile-backup.fish --self-test'
        run_self_test
    case '*'
        fail 'Usage: fish profile-backup.fish path [--null] | backup | restore /absolute/backup-directory | --self-test | --help | --version'
end
