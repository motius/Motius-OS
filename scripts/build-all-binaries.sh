#!/usr/bin/env bash
# Compiles ALL 11 active MotiusOS 1.2.3 native C binaries inside the Debian 13 Trixie
# builder chroot (/root/trixie-builder) with strict warnings, strips them, verifies
# shared library linkage (ldd), and installs them into includes.chroot.
set -euo pipefail

SRC_DIR="/mnt/d/cutefish-flow/src"
PROTO_DIR="/mnt/d/cutefish-flow/protocols"
DST_DIR="/mnt/d/cutefish-flow/iso/config/includes.chroot/usr/libexec/cutefish-compat"
CHROOT="/root/trixie-builder"
BUILD_TMP="$CHROOT/tmp/motius-123-build"

rm -rf "$BUILD_TMP"
mkdir -p "$BUILD_TMP" "$DST_DIR"

cp -f "$SRC_DIR/motiusd.c" \
      "$SRC_DIR/cf-spotlight-ui.c" \
      "$SRC_DIR/motius-wallpaper-daemon.c" \
      "$SRC_DIR/motius-wallpaper-ui.c" \
      "$SRC_DIR/motius-glass-ui.c" \
      "$SRC_DIR/motius-store-ui.c" \
      "$SRC_DIR/motius-update-ui.c" \
      "$SRC_DIR/motius-webapps-ui.c" \
      "$SRC_DIR/motius-boot-ui.c" \
      "$SRC_DIR/motius-bench-ui.c" \
      "$SRC_DIR/motius-welcome-ui.c" \
      "$PROTO_DIR/cutefish-shell-v1.xml" \
      "$PROTO_DIR/cutefish-surface-blur-v1.xml" \
      "$PROTO_DIR/cutefish-window-hints-v1.xml" \
      "$BUILD_TMP/"

sed -i 's/\r$//' "$BUILD_TMP"/*.c "$BUILD_TMP"/*.xml

echo "=== Compiling all 11 MotiusOS 1.2.3 native C binaries inside Debian 13 Trixie chroot ==="
chroot "$CHROOT" /usr/bin/env -i PATH=/usr/sbin:/usr/bin:/sbin:/bin bash -euo pipefail -c '
    cd /tmp/motius-123-build

    CFLAGS="-O2 -Wall -Wextra -Werror=implicit-function-declaration"
    GTK_FLAGS="$(pkg-config --cflags --libs gtk+-3.0)"
    GTK_WL_FLAGS="$(pkg-config --cflags --libs gtk+-3.0 wayland-client)"
    WP_FLAGS="$(pkg-config --cflags --libs wayland-client wayland-egl egl glesv2 mpv)"

    wayland-scanner client-header /usr/share/wayland-protocols/stable/xdg-shell/xdg-shell.xml xdg-shell-client-protocol.h
    wayland-scanner private-code  /usr/share/wayland-protocols/stable/xdg-shell/xdg-shell.xml xdg-shell-client-protocol.c

    wayland-scanner client-header cutefish-shell-v1.xml cutefish-shell-v1-client-protocol.h
    wayland-scanner private-code  cutefish-shell-v1.xml cutefish-shell-v1-client-protocol.c

    wayland-scanner client-header cutefish-surface-blur-v1.xml cutefish-surface-blur-v1-client-protocol.h
    wayland-scanner private-code  cutefish-surface-blur-v1.xml cutefish-surface-blur-v1-client-protocol.c

    wayland-scanner client-header cutefish-window-hints-v1.xml cutefish-window-hints-v1-client-protocol.h
    wayland-scanner private-code  cutefish-window-hints-v1.xml cutefish-window-hints-v1-client-protocol.c

    echo " [1/11] motiusd..."
    gcc $CFLAGS -o motiusd motiusd.c $(pkg-config --cflags --libs gio-2.0)

    echo " [2/11] cf-spotlight-ui..."
    gcc $CFLAGS -o cf-spotlight-ui cf-spotlight-ui.c \
        cutefish-surface-blur-v1-client-protocol.c \
        cutefish-window-hints-v1-client-protocol.c \
        $GTK_WL_FLAGS -lm

    echo " [3/11] motius-wallpaper-daemon..."
    gcc $CFLAGS -o motius-wallpaper-daemon motius-wallpaper-daemon.c \
        xdg-shell-client-protocol.c \
        cutefish-shell-v1-client-protocol.c \
        $WP_FLAGS

    echo " [4/11] motius-wallpaper-ui..."
    gcc $CFLAGS -o motius-wallpaper-ui motius-wallpaper-ui.c \
        cutefish-surface-blur-v1-client-protocol.c \
        cutefish-window-hints-v1-client-protocol.c \
        $GTK_WL_FLAGS -lm

    echo " [5/11] motius-glass-ui..."
    gcc $CFLAGS -o motius-glass-ui motius-glass-ui.c $GTK_FLAGS -lm

    echo " [6/11] motius-store-ui..."
    gcc $CFLAGS -o motius-store-ui motius-store-ui.c $GTK_FLAGS

    echo " [7/11] motius-update-ui..."
    gcc $CFLAGS -o motius-update-ui motius-update-ui.c $GTK_FLAGS

    echo " [8/11] motius-webapps-ui..."
    gcc $CFLAGS -o motius-webapps-ui motius-webapps-ui.c $GTK_FLAGS

    echo " [9/11] motius-boot-ui..."
    gcc $CFLAGS -o motius-boot-ui motius-boot-ui.c $GTK_FLAGS

    echo "[10/11] motius-bench-ui..."
    gcc $CFLAGS -o motius-bench-ui motius-bench-ui.c $GTK_FLAGS -lm

    echo "[11/11] motius-welcome-ui..."
    gcc $CFLAGS -o motius-welcome-ui motius-welcome-ui.c $GTK_FLAGS

    BINS=(
        motiusd
        cf-spotlight-ui
        motius-wallpaper-daemon
        motius-wallpaper-ui
        motius-glass-ui
        motius-store-ui
        motius-update-ui
        motius-webapps-ui
        motius-boot-ui
        motius-bench-ui
        motius-welcome-ui
    )
    strip "${BINS[@]}"
    ls -lh "${BINS[@]}"

    echo "=== Verifying ldd shared libraries ==="
    for b in "${BINS[@]}"; do
        if ldd "./$b" | grep -q "not found"; then
            echo "FAIL: missing shared lib in $b:"
            ldd "./$b"
            exit 1
        fi
    done
'

BINS=(
    motiusd
    cf-spotlight-ui
    motius-wallpaper-daemon
    motius-wallpaper-ui
    motius-glass-ui
    motius-store-ui
    motius-update-ui
    motius-webapps-ui
    motius-boot-ui
    motius-bench-ui
    motius-welcome-ui
)
for b in "${BINS[@]}"; do
    cp -f "$BUILD_TMP/$b" "$DST_DIR/$b"
    chmod 0755 "$DST_DIR/$b"
done

# Remove retired motius-clip-ui binary if present
rm -f "$DST_DIR/motius-clip-ui"

echo "ALL_11_BINARIES_BUILT_AND_VERIFIED"
