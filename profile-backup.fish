#!/usr/bin/env fish
# Zero Hour Reforged on CachyOS. First distributed with guide Revision 55. CC BY 4.0.
# Run as the same user and with the same profile environment as the game. Close the game first.

function fail
    printf '%s\n' "$argv" >&2
    exit 1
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

function backup_profile
    set -l profile (profile_directory --zero | string split0)
    or exit 1
    require_separate_home "$profile"
    set -l marker (find "$profile" -mindepth 1 -maxdepth 1 \( \
        -type f \( -iname Options.ini -o -iname Registry.ini \) -o \
        -type d \( -iname Save -o -iname ReforgedArt \) \) -print -quit)
    or fail 'Could not read the profile directory.'
    if test (count $marker) -eq 0
        fail 'No game settings, Save or ReforgedArt directory found. Check the active profile after a first run.'
    end
    set -l special (find "$profile" ! -type f ! -type d -print -quit)
    or fail 'Could not read the entire profile.'
    if test (count $special) -gt 0
        fail "Symbolic link or special file found: $special[1]. Use a separate copy of the profile with standalone files."
    end
    set -l backup (mktemp -d -- "$home_dir/zh-backup.XXXXXXXX" | string collect)
    or exit 1
    cd -- "$backup"
    or exit 1
    command tar --create --gzip --file=profile.tar.gz.partial --directory="$profile" .
    and gzip --test -- profile.tar.gz.partial
    and command tar --list --gzip --file=profile.tar.gz.partial >/dev/null
    and mv -- profile.tar.gz.partial profile.tar.gz
    and sha256sum -- profile.tar.gz > SHA256SUMS.partial
    and mv -- SHA256SUMS.partial SHA256SUMS
    and sha256sum --check --strict --status SHA256SUMS
    or fail "Backup incomplete. Inspect $backup before using it."
    printf '%s\n' "$backup"
end

function restore_profile --argument-names chosen
    string match -q '/*' -- "$chosen"
    or fail 'Pass the absolute path to a backup directory you created.'
    set -l active (profile_location | string split0)
    or exit 1
    if test -d "$active"
        require_separate_home "$active"
    end
    cd -- "$chosen"
    or exit 1
    for file in profile.tar.gz SHA256SUMS
        if not test -f "$file"; or test -L "$file"
            fail "Missing or linked backup file: $file"
        end
    end
    # Compare exactly one manifest entry. Only this fixed archive name is accepted.
    set -l expected (string collect < SHA256SUMS)
    set -l actual (sha256sum -- profile.tar.gz)
    or exit 1
    test "$actual" = "$expected"
    or fail 'Checksum mismatch or invalid manifest. No recovery directory was created.'
    command tar --list --gzip --file=profile.tar.gz >/dev/null
    or fail 'Could not read the archive.'
    set -l recovery (mktemp -d -- "$home_dir/zh-recovery.XXXXXXXX" | string collect)
    or exit 1
    command tar --extract --gzip --no-same-owner --no-same-permissions --file=profile.tar.gz --directory="$recovery"
    or fail "Recovery incomplete. Inspect $recovery before using it."
    printf '%s\n' "$recovery"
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
        test (count $argv) -eq 1; or fail 'Usage: fish profile-backup.fish path'
        profile_directory
    case backup
        test (count $argv) -eq 1; or fail 'Usage: fish profile-backup.fish backup'
        backup_profile
    case restore
        test (count $argv) -eq 2; or fail 'Usage: fish profile-backup.fish restore /absolute/backup-directory'
        restore_profile "$argv[2]"
    case '*'
        fail 'Usage: fish profile-backup.fish path | backup | restore /absolute/backup-directory'
end
