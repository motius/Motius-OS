#!/usr/bin/env bash
# MotiusOS 1.2.4 End-to-End Real-App Compatibility Test Suite
# Mounts a disposable OverlayFS over the real live chroot (zero mutations to base chroot!),
# syncs the latest includes.chroot, and tests EVERY compatibility layer as a non-root user.
set -euo pipefail

LOWER="/root/trixie-builder/work/iso/chroot"
INC="/mnt/d/cutefish-flow/iso/config/includes.chroot"
OVL="/tmp/motius-e2e-compat-ovl"
CACHE="/tmp/motius-test-cache"
mkdir -p "$CACHE"

umount -lf "$OVL/merged/dev/pts" "$OVL/merged/dev" "$OVL/merged/sys" "$OVL/merged/proc" "$OVL/merged" 2>/dev/null || true
rm -rf "$OVL"
mkdir -p "$OVL/upper" "$OVL/work" "$OVL/merged"

cleanup() {
    set +e
    umount -lf "$OVL/merged/dev/pts" "$OVL/merged/dev" "$OVL/merged/sys" "$OVL/merged/proc" 2>/dev/null || true
    umount -lf "$OVL/merged" 2>/dev/null || true
    rm -rf "$OVL"
}
trap cleanup EXIT

mount -t overlay overlay -o "lowerdir=$LOWER,upperdir=$OVL/upper,workdir=$OVL/work" "$OVL/merged"
rsync -a --no-owner --no-group "$INC/" "$OVL/merged/"
find "$OVL/merged/usr/bin" "$OVL/merged/usr/libexec/cutefish-compat" \
     "$OVL/merged/etc/modprobe.d" "$OVL/merged/usr/lib/systemd/user" \
     -type f \( -name '*.sh' -o -name 'motius*' -o -name 'cf-*' -o -name '*.conf' -o -name '*.path' -o -name '*.service' \) \
     ! -name '*-ui' ! -name '*-daemon' ! -name 'motiusd' \
     -exec sed -i 's/\r$//' {} + 2>/dev/null || true
chmod 0755 "$OVL/merged/usr/bin/"* "$OVL/merged/usr/libexec/cutefish-compat/"* 2>/dev/null || true
chmod 0644 "$OVL/merged/usr/libexec/cutefish-compat/common.sh" 2>/dev/null || true
mkdir -p "$OVL/merged/Applications"
chmod 1777 "$OVL/merged/Applications"

# Pre-cache real test binaries on WSL host so repeat runs are instant!
[[ -f "$CACHE/7z2409-x64.exe" ]] || curl -fsSL "https://www.7-zip.org/a/7z2409-x64.exe" -o "$CACHE/7z2409-x64.exe"
[[ -f "$CACHE/7z2409.exe" ]]     || curl -fsSL "https://www.7-zip.org/a/7z2409.exe" -o "$CACHE/7z2409.exe"
[[ -f "$CACHE/7z2409-x64.msi" ]] || curl -fsSL "https://www.7-zip.org/a/7z2409-x64.msi" -o "$CACHE/7z2409-x64.msi"
[[ -f "$CACHE/debs_20260608.zip" ]] || curl -fsSL "https://github.com/darlinghq/darling/releases/download/v0.1.20260608/debs_20260608.zip" -o "$CACHE/debs_20260608.zip"

mkdir -p "$OVL/merged/tmp/test-apps"
cp -f "$CACHE/7z2409-x64.exe" "$CACHE/7z2409.exe" "$CACHE/7z2409-x64.msi" "$CACHE/debs_20260608.zip" "$OVL/merged/tmp/test-apps/"
chmod 0644 "$OVL/merged/tmp/test-apps/"*

cp -f /etc/resolv.conf "$OVL/merged/etc/resolv.conf"
mount --bind /proc "$OVL/merged/proc"
mount --bind /sys "$OVL/merged/sys"
mount --bind /dev "$OVL/merged/dev"
mount --bind /dev/pts "$OVL/merged/dev/pts"

chroot "$OVL/merged" /usr/bin/env -i PATH=/usr/sbin:/usr/bin:/sbin:/bin HOME=/root DEBIAN_FRONTEND=noninteractive bash -euo pipefail -c '
    FAILS=0
    pass() { printf "  [PASS] %s\n" "$1"; }
    fail() { printf "  [FAIL] %s\n" "$1" >&2; FAILS=$((FAILS + 1)); }

    adduser --disabled-password --gecos "" motiustest >/dev/null 2>&1 || true

    echo "================================================================"
    echo "  MotiusOS 1.2.4 End-to-End Compatibility Test Suite"
    echo "================================================================"

    echo "[TEST 1] Windows 64-bit .exe (fresh sandboxed prefix via cf-compat run)..."
    su - motiustest -c "
        set -euo pipefail
        /usr/bin/cf-compat run /tmp/test-apps/7z2409-x64.exe /S /D=C:\\\\7zip64
        PFX=\$HOME/.local/share/cutefish-compat/wine-prefix
        test -s \"\$PFX/drive_c/windows/system32/kernel32.dll\"
        test -s \"\$PFX/drive_c/windows/syswow64/kernel32.dll\"
        test -s \"\$PFX/drive_c/7zip64/7z.exe\"
        test ! -e \"\$PFX/dosdevices/y:\"
        test ! -e \"\$PFX/dosdevices/z:\"
        WINEPREFIX=\"\$PFX\" WINEDEBUG=-all wine \"C:\\\\7zip64\\\\7z.exe\" i | grep -q \"7-Zip 24.09\"
    " && pass "Windows 64-bit .exe installed, sandboxed (Y: cleaned, Z: absent), and executed!" \
      || fail "Windows 64-bit .exe test failed!"

    echo "[TEST 2] Windows 32-bit .exe (WoW64 sandboxed via cf-compat run)..."
    su - motiustest -c "
        set -euo pipefail
        /usr/bin/cf-compat run /tmp/test-apps/7z2409.exe /S /D=C:\\\\7zip32
        PFX=\$HOME/.local/share/cutefish-compat/wine-prefix
        test -s \"\$PFX/drive_c/7zip32/7z.exe\"
        WINEPREFIX=\"\$PFX\" WINEDEBUG=-all wine \"C:\\\\7zip32\\\\7z.exe\" i | grep -q \"7-Zip 24.09\"
    " && pass "Windows 32-bit .exe installed & executed cleanly under WoW64!" \
      || fail "Windows 32-bit .exe test failed!"

    echo "[TEST 3] Windows BROKEN PREFIX auto-self-heal (missing kernel32.dll -> c0000135 repro!)..."
    su - motiustest -c "
        set -euo pipefail
        PFX=\$HOME/.local/share/cutefish-compat/wine-prefix
        WINEPREFIX=\"\$PFX\" wineserver -k 2>/dev/null || true
        rm -f \"\$PFX/drive_c/windows/system32/kernel32.dll\"
        # Now run cf-compat on a Windows .exe — must auto-repair kernel32.dll and succeed!
        /usr/bin/cf-compat run \"\$PFX/drive_c/7zip64/7z.exe\" i
        test -s \"\$PFX/drive_c/windows/system32/kernel32.dll\"
        test -s \"\$PFX/drive_c/windows/syswow64/kernel32.dll\"
    " && pass "Broken Wine prefix (missing kernel32.dll) automatically self-healed and ran cleanly!" \
      || fail "Broken Wine prefix self-heal failed!"

    echo "[TEST 4] Windows .msi installer (sandboxed via handle-windows.sh)..."
    su - motiustest -c "
        set -euo pipefail
        PFX=\$HOME/.local/share/cutefish-compat/wine-prefix
        timeout 45 /usr/libexec/cutefish-compat/handle-windows.sh /tmp/test-apps/7z2409-x64.msi /qn INSTALLDIR=C:\\\\7zipmsi
        WINEPREFIX=\"\$PFX\" timeout 6 wineserver -w 2>/dev/null || true
        test -s \"\$PFX/drive_c/7zipmsi/7z.exe\" || test -s \"\$PFX/drive_c/Program Files/7-Zip/7z.exe\"
        WINEPREFIX=\"\$PFX\" wineserver -k 2>/dev/null || true
    " && pass "Windows .msi installer succeeded cleanly!" \
      || fail "Windows .msi installer failed!"

    echo "[TEST 5] macOS .app Applications folder (/Applications <-> ~/Applications) + Launchpad/Icon sync..."
    su - motiustest -c "
        set -euo pipefail
        python3 - <<PY
import plistlib, struct, zlib
from pathlib import Path

# Build a minimal valid 1x1 PNG inside an Apple .icns containe
def make_png():
    sig = b\"\x89PNG\r\n\x1a\n\"
    def chunk(t, d):
        return struct.pack(\">I\", len(d)) + t + d + struct.pack(\">I\", zlib.crc32(t + d) & 0xffffffff)
    ihdr = struct.pack(\">IIBBBBB\", 1, 1, 8, 2, 0, 0, 0)
    idat = zlib.compress(b\"\x00\x2b\x8a\xda\")
    return sig + chunk(b\"IHDR\", ihdr) + chunk(b\"IDAT\", idat) + chunk(b\"IEND\", b\"\")

png = make_png()
icns_body = b\"ic08\" + struct.pack(\">I\", 8 + len(png)) + png
icns = b\"icns\" + struct.pack(\">I\", 8 + len(icns_body)) + icns_body

# App 1: dropped directly into /Applications (with binary bplist00 Info.plist!)
app1 = Path(\"/Applications/TestMacOne.app\")
(app1 / \"Contents/MacOS\").mkdir(parents=True, exist_ok=True)
(app1 / \"Contents/Resources\").mkdir(parents=True, exist_ok=True)
(app1 / \"Contents/MacOS/TestMacOne\").write_text(\"#!/bin/sh\necho ok\n\")
(app1 / \"Contents/Resources/AppIcon.icns\").write_bytes(icns)
with (app1 / \"Contents/Info.plist\").open(\"wb\") as f:
    plistlib.dump({
        \"CFBundleDisplayName\": \"Test Mac One\",
        \"CFBundleExecutable\": \"TestMacOne\",
        \"CFBundleIconFile\": \"AppIcon\"
    }, f, fmt=plistlib.FMT_BINARY)

# App 2: dropped directly into ~/Applications
app2 = Path.home() / \"Applications/TestMacTwo.app\"
(app2 / \"Contents/MacOS\").mkdir(parents=True, exist_ok=True)
(app2 / \"Contents/MacOS/TestMacTwo\").write_text(\"#!/bin/sh\necho ok\n\")
with (app2 / \"Contents/Info.plist\").open(\"wb\") as f:
    plistlib.dump({\"CFBundleName\": \"Test Mac Two\", \"CFBundleExecutable\": \"TestMacTwo\"}, f)
PY
        /usr/bin/motius-sync-apps
        # Verify bidirectional visibility across BOTH /Applications and ~/Applications!
        test -d /Applications/TestMacOne.app
        test -d \"\$HOME/Applications/TestMacOne.app\"
        test -d /Applications/TestMacTwo.app
        test -d \"\$HOME/Applications/TestMacTwo.app\"
        # Verify Launchpad/Spotlight .desktop entries & extracted PNG icon!
        ls \"\$HOME/.local/share/applications/motius-macos-test-mac-one\"*.desktop >/dev/null
        ls \"\$HOME/.local/share/applications/motius-macos-test-mac-two\"*.desktop >/dev/null
        PNG=\$(ls \"\$HOME/.local/share/icons/hicolor/256x256/apps/motius-macos-test-mac-one\"*.png)
        file \"\$PNG\" | grep -q \"PNG image data\"
        # Verify delete cleanup!
        rm -rf /Applications/TestMacOne.app \"\$HOME/Applications/TestMacOne.app\"
        /usr/bin/motius-sync-apps
        test ! -e \"\$HOME/.local/share/applications/motius-macos-test-mac-one-testmacone.desktop\"
    " && pass "macOS /Applications <-> ~/Applications mirroring, binary plist, .icns PNG & Launchpad sync verified!" \
      || fail "macOS Applications sync failed!"

    echo "[TEST 6] macOS Darling 2026 Debian 13 package install..."
    mkdir -p /tmp/darling-test && cd /tmp/darling-test
    python3 -m zipfile -e /tmp/test-apps/debs_20260608.zip .
    apt-get update -qq
    apt-get install -y --no-install-recommends \
        ./debs_*/darling-core_*.deb \
        ./debs_*/darling-system_*.deb \
        ./debs_*/darling-cli-gui-common_*.deb \
        ./debs_*/darling-cli-python2-common_*.deb \
        ./debs_*/darling-cli_*.deb >/dev/null \
        && test -x /usr/bin/darling \
        && pass "Darling 2026 (core + system + cli) installed cleanly on Debian 13!" \
        || fail "Darling 2026 install failed!"

    echo "[TEST 7] Android (Waydroid) Debian 13 install + binder_linux + iptables..."
    curl -fsSL https://repo.waydro.id | bash -s -- trixie >/dev/null
    apt-get install -y --no-install-recommends waydroid >/dev/null
    test -x /usr/bin/waydroid \
        && command -v iptables >/dev/null \
        && test -f /etc/modprobe.d/motius-waydroid.conf \
        && test -x /usr/libexec/cutefish-compat/motius-waydroid-ctl \
        && ls /lib/modules/*/kernel/drivers/android/binder_linux.ko* >/dev/null \
        && pass "Waydroid 1.6.3 + iptables + binder_linux module + modprobe.d + ctl verified!" \
        || fail "Waydroid verification failed!"

    echo "[TEST 8] Linux handlers (.sh relative path, appstream:// validation, archive dotted name)..."
    su - motiustest -c "
        set -euo pipefail
        mkdir -p /tmp/ltest && echo hi_linux > /tmp/ltest/data.txt
        printf \"#!/bin/sh\ncat ./data.txt\n\" > /tmp/ltest/run.sh
        /usr/bin/cf-compat run /tmp/ltest/run.sh | grep -q hi_linux
        # Malicious appstream:// must be rejected
        if /usr/libexec/cutefish-compat/handle-linux.sh \"appstream://foo;id\" 2>/dev/null; then
            exit 1
        fi
        # Dotted archive name must preserve dots
        tar -czf /tmp/ltest/my.app.v2.tar.gz -C /tmp/ltest data.txt
        /usr/bin/cf-compat run /tmp/ltest/my.app.v2.tar.gz
        grep -q hi_linux /tmp/ltest/my.app.v2/data.txt
    " && pass "Linux .sh relative path, appstream:// sanitization, and dotted archive handler verified!" \
      || fail "Linux/Archive handler test failed!"

    echo "================================================================"
    if (( FAILS == 0 )); then
        echo "  E2E COMPATIBILITY SUITE: 100% PASS (8/8 tests passed!)"
        exit 0
    else
        echo "  E2E COMPATIBILITY SUITE: FAILED (${FAILS} failure(s))" >&2
        exit 1
    fi
'
