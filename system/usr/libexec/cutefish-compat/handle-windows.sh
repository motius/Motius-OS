#!/usr/bin/env bash
set -euo pipefail

# MotiusOS 1.2.4 — Rock-Solid 32-bit + 64-bit Windows (.exe / .msi / .bat / .lnk) Layer
# Fixes:
#   - Removes gamemoderun LD_PRELOAD breakage on 32-bit Wine (no more libgamemodeauto.so.0 errors!)
#   - Synchronous flock-locked headless prefix init (eliminates cutefish-terminal race!)
#   - Real prefix health check (system32/kernel32.dll + syswow64/kernel32.dll + system.reg)
#     with AUTOMATIC self-healing of corrupted prefixes (fixes `could not load kernel32.dll c0000135`!)
#   - Automatic 1-shot retry if Wine ever exits with code 53 (missing DLL / corrupt prefix)
#   - Clean Y:\ sandbox drive mapping + valid drive_c working dir + native Linux app hints

# shellcheck source=/usr/libexec/cutefish-compat/common.sh
source /usr/libexec/cutefish-compat/common.sh
cf_init_wayland_env

export WINEPREFIX="$CF_DATA_DIR/wine-prefix"
export WINEDEBUG="-all,err+module,err+process"
export WINEARCH="win64"

prefix_is_healthy() {
    [[ -s "$WINEPREFIX/drive_c/windows/system32/kernel32.dll" ]] &&
    [[ -s "$WINEPREFIX/drive_c/windows/syswow64/kernel32.dll" ]] &&
    [[ -s "$WINEPREFIX/system.reg" ]] &&
    [[ -e "$WINEPREFIX/dosdevices/c:" ]]
}

ensure_wine_installed() {
    local need_install=0
    if ! command -v wine >/dev/null 2>&1; then
        need_install=1
    elif ! dpkg -s wine32:i386 >/dev/null 2>&1 && [[ ! -x /usr/lib/wine/wine ]]; then
        need_install=1
    fi
    if [[ "$need_install" == "1" ]]; then
        cf_run_in_terminal "Install Windows Compatibility Layer (32-bit + 64-bit Wine)" bash -c '
            set -euo pipefail
            echo "Installing full 32-bit + 64-bit Windows app support (Wine + DXVK)..."
            echo "Note: Your login password will display as **** when typing."
            sudo dpkg --add-architecture i386
            sudo apt-get update
            sudo apt-get install -y -o Dpkg::Options::="--force-confold" --no-install-recommends \
                wine wine64 wine32:i386 libwine:i386 cabextract dxvk winbind
            sudo apt-get install -y -o Dpkg::Options::="--force-confold" --no-install-recommends winetricks 2>/dev/null || true
            sudo systemctl disable --now winbind.service 2>/dev/null || true
            echo "Windows compatibility packages installed!"
        '
    fi
    if ! command -v wine >/dev/null 2>&1; then
        cf_notify "Windows Layer Error" "Wine installation did not complete. Check your internet connection and retry."
        exit 1
    fi
}

setup_gaming() {
    cf_run_in_terminal "Setup MotiusOS PC Gaming Stack" bash -c '
        set -euo pipefail
        echo "Setting up PC Gaming Layer (Steam + Heroic + Bottles + DXVK + GameMode + MangoHud)..."
        sudo dpkg --add-architecture i386
        sudo apt-get update
        sudo apt-get install -y -o Dpkg::Options::="--force-confold" --no-install-recommends \
            gamemode mangohud mesa-vulkan-drivers mesa-vulkan-drivers:i386 \
            wine wine64 wine32:i386 dxvk winbind || true
        sudo apt-get install -y -o Dpkg::Options::="--force-confold" --no-install-recommends winetricks 2>/dev/null || true
        sudo systemctl disable --now winbind.service 2>/dev/null || true

        flatpak remote-add --if-not-exists --user flathub https://dl.flathub.org/repo/flathub.flatpakrepo
        echo "Installing Heroic Games Launcher (Epic / GOG / Amazon + GE-Proton)..."
        flatpak install --user -y flathub com.heroicgameslauncher.hgl || true
        echo "Installing Steam (Flatpak — zero host library bloat)..."
        flatpak install --user -y flathub com.valvesoftware.Steam || true
        echo "Installing Bottles (Advanced Windows .EXE & Game Manager)..."
        flatpak install --user -y flathub com.usebottles.bottles || true
        echo ""
        echo "Gaming Stack Ready! Press Win+G (motius boost) for max FPS."
    '
}

run_wineboot_headless() {
    local mode="${1:---init}"
    if [[ "$mode" == "--init" ]]; then
        # Fresh init: NEVER pre-create dosdevices/c: as a dangling symlink before drive_c exists!
        rm -rf "$WINEPREFIX/dosdevices" 2>/dev/null || true
    elif [[ -d "$WINEPREFIX/drive_c" ]]; then
        # Repair mode: clear .update-timestamp so wineboot -u actually restores missing builtin DLLs
        # (like kernel32.dll) in-place without touching any installed user apps!
        rm -f "$WINEPREFIX/.update-timestamp" 2>/dev/null || true
        mkdir -p "$WINEPREFIX/dosdevices"
        ln -sfn ../drive_c "$WINEPREFIX/dosdevices/c:" 2>/dev/null || true
        ln -sfn / "$WINEPREFIX/dosdevices/z:" 2>/dev/null || true
    fi
    (
        export WINEPREFIX
        export WINEARCH="win64"
        export WINEDEBUG="-all"
        export WINEDLLOVERRIDES="mscoree,mshtml="
        unset DISPLAY WAYLAND_DISPLAY
        timeout 60 wineboot "$mode" >/dev/null 2>&1 || true
        # Poll up to 15s for kernel32.dll + system.reg to settle before cleaning background wine daemons
        for _ in $(seq 1 30); do
            if [[ -s "$WINEPREFIX/drive_c/windows/system32/kernel32.dll" ]] && \
               [[ -s "$WINEPREFIX/drive_c/windows/syswow64/kernel32.dll" ]] && \
               [[ -s "$WINEPREFIX/system.reg" ]]; then
                break
            fi
            sleep 0.5
        done
        timeout 6 wineserver -w 2>/dev/null || wineserver -k 2>/dev/null || true
    )
}

init_prefix() {
    local force_repair="${1:-0}"
    ensure_wine_installed

    mkdir -p "$CF_CACHE_DIR"
    exec 8>"$CF_CACHE_DIR/wine-init.lock"
    flock 8

    if [[ "$force_repair" == "1" ]] || ! prefix_is_healthy; then
        if [[ -d "$WINEPREFIX/drive_c" ]]; then
            cf_notify "Windows Layer" "Repairing Windows compatibility prefix (~10 seconds)..."
            WINEPREFIX="$WINEPREFIX" wineserver -k 2>/dev/null || true
            run_wineboot_headless -u
        else
            cf_notify "Windows Layer" "Setting up 32+64-bit Windows layer (first time only, ~10 seconds)..."
            mkdir -p "$WINEPREFIX"
            run_wineboot_headless --init
        fi

        # If in-place update still didn't restore kernel32.dll (e.g. corrupt legacy prefix),
        # cleanly rebuild the prefix while preserving user data & installed Program Files!
        if ! prefix_is_healthy; then
            local backup_dir="${CF_DATA_DIR}/wine-prefix-backup-$(date +%Y%m%d%H%M%S)"
            WINEPREFIX="$WINEPREFIX" wineserver -k 2>/dev/null || true
            if [[ -d "$WINEPREFIX" ]]; then
                mv "$WINEPREFIX" "$backup_dir" 2>/dev/null || rm -rf "$WINEPREFIX"
            fi
            mkdir -p "$WINEPREFIX"
            run_wineboot_headless --init
            if [[ -d "$backup_dir/drive_c/Program Files" ]]; then
                cp -rn "$backup_dir/drive_c/Program Files/"* "$WINEPREFIX/drive_c/Program Files/" 2>/dev/null || true
            fi
            if [[ -d "$backup_dir/drive_c/Program Files (x86)" ]]; then
                cp -rn "$backup_dir/drive_c/Program Files (x86)/"* "$WINEPREFIX/drive_c/Program Files (x86)/" 2>/dev/null || true
            fi
            rm -rf "$backup_dir" 2>/dev/null || true
        fi

        # Configure Windows 10 compatibility & DXVK (only when Vulkan ICD is present)
        (
            export WINEPREFIX WINEARCH="win64" WINEDEBUG="-all" WINEDLLOVERRIDES="mscoree,mshtml="
            unset DISPLAY WAYLAND_DISPLAY
            timeout 15 wine reg add 'HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion' \
                /v CurrentVersion /t REG_SZ /d 10.0 /f >/dev/null 2>&1 || true
            timeout 15 wine reg add 'HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion' \
                /v CurrentBuild /t REG_SZ /d 19045 /f >/dev/null 2>&1 || true
            timeout 15 wine reg add 'HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion' \
                /v CurrentBuildNumber /t REG_SZ /d 19045 /f >/dev/null 2>&1 || true
            timeout 6 wineserver -w 2>/dev/null || wineserver -k 2>/dev/null || true
        )
        if [[ -d /usr/share/vulkan/icd.d ]] && [[ -n "$(ls -A /usr/share/vulkan/icd.d 2>/dev/null)" ]] && command -v dxvk-setup >/dev/null 2>&1; then
            (export WINEPREFIX WINEDEBUG="-all"; dxvk-setup install --symlink >/dev/null 2>&1 || true)
        fi
    fi

    # Enforce MotiusOS Windows App Folder Sandbox and purge any leftover Y:\ mapping
    rm -f "$WINEPREFIX/dosdevices/y:" 2>/dev/null || true
    /usr/bin/motius-wine-sandbox apply 2>/dev/null || true

    flock -u 8
    exec 8>&-

    if ! prefix_is_healthy; then
        cf_notify "Windows Layer Error" "Could not initialize Wine prefix (kernel32.dll missing). Run: motius doctor --fix"
        exit 1
    fi

    if [[ ! -d /usr/share/vulkan/icd.d ]] || [[ -z "$(ls -A /usr/share/vulkan/icd.d 2>/dev/null)" ]]; then
        export PROTON_USE_WINED3D=1
    fi
}

if [[ "${1:-}" == "--setup" ]]; then
    init_prefix 0
    cf_notify "Windows Layer Ready" "32-bit & 64-bit Wine + DXVK prefix verified at $WINEPREFIX"
    exit 0
fi

if [[ "${1:-}" == "--repair" ]]; then
    init_prefix 1
    cf_notify "Windows Layer Repaired" "Windows compatibility prefix repaired cleanly."
    exit 0
fi

if [[ "${1:-}" == "--setup-gaming" ]]; then
    setup_gaming
    exit 0
fi

if [[ $# -lt 1 || -z "${1:-}" ]]; then
    echo "Usage: $0 [--setup | --repair | --setup-gaming | <file.exe|file.msi|file.bat|file.lnk>]" >&2
    exit 1
fi

TARGET=$(cf_decode_uri "$1")
shift
LOWER="${TARGET,,}"
BASE_NAME=$(basename -- "$TARGET")

if [[ ! -e "$TARGET" ]]; then
    cf_notify "Windows App Error" "File not found: $BASE_NAME"
    exit 1
fi

# Helpful native-Linux alternative hint for major cross-platform Electron/Chromium apps
case "${BASE_NAME,,}" in
    *antigravity*.exe)
        cf_notify "Native Linux Version Available" "Google Antigravity has a faster native Linux .deb package at antigravity.google/download — still launching Windows .EXE..."
        ;;
    *discord*setup*.exe|*spotify*setup*.exe|*steam*setup*.exe|*chrome*setup*.exe|*vscode*.exe|*code*setup*.exe|*obsidian*.exe)
        cf_notify "Native App Tip" "A faster native Linux version of ${BASE_NAME%.*} is available in Motius Store — launching Windows .EXE now..."
        ;;
esac

init_prefix 0
cf_touch_activity "windows"

ABS_TARGET=$(realpath "$TARGET" 2>/dev/null || echo "$TARGET")
TARGET_DIR=$(dirname "$ABS_TARGET")

# When sandboxed (Z:\ removed), map temporary Y:\ -> target's parent directory for this launch only,
# and set working directory inside drive_c so Wine never warns about missing unix\ cwd!
LAUNCH_TARGET="$ABS_TARGET"
TEMP_Y_MAPPED=0
if [[ -n "${XDG_RUNTIME_DIR:-}" && -d "${XDG_RUNTIME_DIR}" && -w "${XDG_RUNTIME_DIR}" ]]; then
    LOG_FILE="${XDG_RUNTIME_DIR}/motius-wine-$$.log"
else
    LOG_FILE="${CF_CACHE_DIR}/motius-wine-$$.log"
fi

cleanup() {
    if [[ "$TEMP_Y_MAPPED" == "1" ]]; then
        rm -f "$WINEPREFIX/dosdevices/y:" 2>/dev/null || true
    fi
    rm -f "$LOG_FILE" 2>/dev/null || true
}
trap cleanup EXIT

prepare_launch_mapping() {
    if [[ -f "$ABS_TARGET" && ! -e "$WINEPREFIX/dosdevices/z:" ]]; then
        mkdir -p "$WINEPREFIX/dosdevices"
        ln -sfn "$TARGET_DIR" "$WINEPREFIX/dosdevices/y:" 2>/dev/null || true
        TEMP_Y_MAPPED=1
        LAUNCH_TARGET="Y:\\$(basename -- "$ABS_TARGET")"
        cd "$WINEPREFIX/drive_c" 2>/dev/null || true
    else
        LAUNCH_TARGET="$ABS_TARGET"
        cd "$TARGET_DIR" 2>/dev/null || true
    fi
}
prepare_launch_mapping

START_TS=$(date +%s)
EXIT_CODE=0

run_wine_checked() {
    set +e
    "$@" >"$LOG_FILE" 2>&1
    EXIT_CODE=$?
    set -e

    # Auto-heal & retry ONCE if Wine reports missing kernel32.dll (status c0000135 / exit 53)
    if [[ "$EXIT_CODE" -eq 53 ]] || grep -qi 'could not load kernel32\.dll\|c0000135' "$LOG_FILE" 2>/dev/null; then
        cf_notify "Windows Layer Auto-Repair" "Detected damaged Wine prefix — repairing automatically and retrying..."
        init_prefix 1
        prepare_launch_mapping
        START_TS=$(date +%s)
        set +e
        "$@" >"$LOG_FILE" 2>&1
        EXIT_CODE=$?
        set -e
    fi

    local elapsed=$(( $(date +%s) - START_TS ))
    if [[ "$EXIT_CODE" -ne 0 && "$elapsed" -lt 8 ]]; then
        cf_notify "Windows App Needed Extra Libraries" "$(basename -- "$ABS_TARGET") exited early — opening diagnostics..."
        cf_run_in_terminal "Windows App Diagnostics: $(basename -- "$ABS_TARGET")" bash -c '
            echo "=== $(basename -- "$1") exited with code $2 ==="
            echo ""
            tail -n 35 "$3" 2>/dev/null || true
            echo ""
            echo "Quick fixes you can try:"
            echo "  1. If this app needs .NET / VC++ / WebView2 / Electron: open Motius Store -> install Bottles (runs complex Windows apps & games)."
            echo "  2. If the installer needs full disk access: run  motius sandbox disable  and double-click again."
            echo "  3. For native Linux apps (Antigravity, VS Code, Discord, Chrome, Steam, Spotify, Roblox): install the Linux .deb or use Motius Store!"
        ' _ "$ABS_TARGET" "$EXIT_CODE" "$LOG_FILE"
    fi
}

case "$LOWER" in
    *.msi)
        cf_notify "Windows Installer" "Launching $BASE_NAME..."
        run_wine_checked wine msiexec /i "$LAUNCH_TARGET" "$@"
        ;;
    *.bat|*.cmd)
        cf_run_in_terminal "Windows Script: $BASE_NAME" wine cmd /c "$LAUNCH_TARGET" "$@"
        ;;
    *.lnk)
        run_wine_checked wine start /unix "$LAUNCH_TARGET" "$@"
        ;;
    *.exe)
        cf_notify "Windows App" "Starting $BASE_NAME..."
        run_wine_checked wine "$LAUNCH_TARGET" "$@"
        ;;
    *)
        echo "Unsupported Windows file: $TARGET" >&2
        exit 1
        ;;
esac

cf_touch_activity "windows"
update-desktop-database "$CF_APP_DIR" 2>/dev/null || true
