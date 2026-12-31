# Changelog

All notable releases of **MotiusOS** are documented here. Every release ships both a full Live USB ISO (`motius-os-<version>-amd64.iso`) and a 1-click over-the-air update (`manifest.json` + `motius-update-latest.tar.gz`).

## [1.3.0] — The Motius Era
### Added
- **Parrot-class Security Suite**: new `motius-security` CLI (`list`, `install`, `audit`, `harden`, `update`) with a categorized 59-package toolkit at `/etc/motius/security-tools.list` — hardening, recon, web analysis, password auditing, wireless, sniffing, forensics and privacy, 100% from official Debian repos.
- **Animated Motius logo** (`motius-logo-animated.svg`): Samsung-style shimmer sweep over the glass M — used on the site, favicon and README.
- Author credit: **Ignatius, Lead Developer at [motius.dev](https://motius.dev)**.
### Changed
- Project rebranded **Gleam OS → Motius OS** across binaries, services, paths, sources and docs (`/etc/gleam/` → `/etc/motius/`, `gleam-*` → `motius-*`, `gleamd` → `motiusd`).
- OTA updates, releases, bug reports and badges now point at `github.com/motius/Motius-OS`.
- **Donations moved from Stripe to [Buy Me Soda](https://buymesoda.com/lllcuDCr25N1a1peiKOCl22Oaf13)** — one link, any amount, no subscriptions; Stripe checkout and monthly tiers removed.
### Security
- `motius-security harden` baseline: AppArmor, UFW (default-deny inbound), fail2ban and auditd enablement, with safe manual opt-in for usbguard.
### Fixed (repo completeness — nothing breaks on a fresh build)
- **Shipped the missing hotkey daemon unit** `usr/lib/systemd/user/cutefish-spotlight-hotkey.service` (starts `motiusd` at login; previously only present in the upstream build tree) and enabled it globally in `motius-post-update.sh`.
- **Shipped default wallpapers** `motius-light.png` / `motius-dark.png` under `/usr/share/backgrounds/cutefishos/` so the default wallpaper resolves on fresh installs (live video wallpapers still fall back to static automatically).
- **Shipped `/usr/share/motius/motius-logo.png`** (plymouth boot-logo source) and **`/usr/lib/os-release`** with correct MotiusOS 1.3.0 branding.
- **Version baseline aligned to 1.3.0** (`/etc/motius/version`, os-release, docs, README all agree).
- **Build scripts made portable**: `wsl-fast-iso.sh`, `verify-release.sh` and `build-motius-update.sh` now honor `MOTIUS_*` environment variables instead of hardcoding the original author's `/mnt/d/...` paths.
- **New `scripts/gen-release-key.sh`**: generates your own Ed25519 OTA signing keypair and rotates `release-signing.pub` — **required before publishing releases** (OTA signature verification is mandatory and the inherited public key has no matching private key).

## [1.2.4] — Universal Compatibility Hotfix
### Fixed
- **Windows (`.exe` / `.msi` via Wine) — Fixed `kernel32.dll` (`status c0000135` / exit code `53`) & `libgamemodeauto.so.0` errors:** Removed `gamemoderun` `LD_PRELOAD` wrapper that broke 32-bit Wine, replaced detached terminal `wineboot --init` with synchronous `flock`-locked headless prefix initialization + readiness verification (`system32/kernel32.dll`, `syswow64/kernel32.dll`, `system.reg`), fixed dangling `dosdevices/c:` and `.update-timestamp` bugs, and added **automatic 1-shot in-place self-heal** + `motius repair-windows` so damaged prefixes repair without deleting installed Windows apps.
- **macOS (`.dmg` / `.app` via Darling) — Fixed `/Applications` visibility, Launchpad sync & 2026 Debian 13 install:** Made `/Applications` user-writable and added `motius-sync-apps` + 0 MB idle `motius-apps-sync.path` systemd user watcher to bidirectionally mirror `.app` bundles across `/Applications`, `~/Applications`, and `~/.darling/Applications`, parse XML & binary `bplist00` `Info.plist`, extract PNG icons from `.icns`, and auto-register/clean Launchpad & Spotlight launchers (`motius sync-apps`). Updated Darling setup to install the latest **2026 `debs_*.zip`** cleanly on Debian 13 Trixie and warn cleanly on Live USB `overlay` filesystems.
- **Android (`.apk` / `.xapk` via Waydroid) — Fixed Debian 13 `binder_linux` kernel config & zero idle RAM:** Added `/etc/modprobe.d/motius-waydroid.conf` (`options binder_linux devices=binder,hwbinder,vndbinder`) and `motius-waydroid-ctl` to load Android Binder IPC, apply NVIDIA SwiftShader fix, and start `waydroid-container.service` on demand while keeping LXC/Waydroid disabled at boot (0 MB idle RAM). Passed explicit `trixie` codename to `repo.waydro.id`.
- **Compatibility Launcher Reliability & E2E Test Suite (`scripts/test-compat-e2e.sh`):** Fixed `cf_run_in_terminal()` single-instance `cutefish-terminal` race with sentinel files, added `$XDG_RUNTIME_DIR` fallback in `cf-compat` & `common.sh`, added native Linux download hints for Electron/IDE apps (including Google Antigravity, VS Code, Discord), and verified 8/8 real-app compatibility tests + 10/10 live QEMU 6.12 kernel boot checks.

## [1.2.3] — Rock-Solid Edition
### Fixed
- **Boot, BIOS 4.6.5 Panic & UEFI Secure Boot (GitHub `#24`):** Added `zz-motius-slim-initrd` hook shrinking `initrd.img` from 133 MB to **60 MB** (while keeping `zram`, `nvme`, `vmd`, `squashfs`, and Plymouth `frame-buffer.so`), unhid the 4-second BIOS ISOLINUX menu, rebuilt 8 MB `boot/grub/efi.img` from signed `shimx64`/`grubx64`/`mmx64`, and added signed Secure Boot packages to the offline ISO `/pool/`.
- **Prevented Cutefish 1.0 Revert on APT Upgrade (GitHub `#14`):** Pinned `cutefish-*` from `download.cutefish.org` / `trixie-nightly` to `-1`, defaulted system upgrades OFF in Motius Updater, and added mandatory **SHA-256 + Ed25519 signature verification** + true semver checking + full rollback snapshots.
- **Motius Store Search Crash, Uninstall & Swapped WebApp Args (GitHub `#17.1`, `#17.6`, Discord):** Rewrote `motius-store-ui` to be 100% async (`GSubprocess` + `GCancellable` + UTF-8 validation), fixed `--user`/`--system` Flatpak uninstalls, and auto-healed inverted WebApp `.desktop` arguments.
- **Chromium White Sign-In Screen & Legacy NVIDIA Tesla 8600M GT Freeze (`#29`–`#31`, Discord):** Removed broken `--enable-zero-copy`/`VaapiIgnoreDriverChecks` flags and added `/run/motius-legacy-gpu` + `/run/motius-tesla-gpu` software WebKit/GL fallback while preserving Optimus iGPUs.
- **Sleep Lid-Wake Black Screen & 90-Second Shutdown Hang (Discord):** Removed forced global `mem_sleep_default=deep` and USB/Wi-Fi PCI autosuspend; rewrote `motius-wallpaper-daemon` with `eglSwapInterval(0)`, `POLLHUP` handling, multi-monitor `wl_output` v4 + HiDPI, battery/occlusion pause, and 3-second `motius-wallpaper.service` stop timeout.
- **Android (Waydroid) Internet, Multi-Window & Idle RAM (`#13`, YouTube, Discord):** Preinstalled `iptables` for Android NAT internet, persisted `persist.waydroid.multi_windows=false`, added atomic `.xapk`/`.apkm` split-APK + OBB install and `motius enable android-arm` (`libndk`), and fixed `reaper.sh` so idle Wine and Waydroid sessions/containers actually stop to reclaim RAM.
- **Desktop Polish, Hardware & Security Audit:** Fixed mouse scroll (`naturalScroll=false`), GTK3/GIMP minimize/maximize buttons + Flatpak override, ASUS X515MA built-in mic quirk (`0x10431f8e`), `"Reboot into Windows Once"`, custom wallpaper persistence across reboots, removed stray `(live)` prompt and dead installer icons on disk installs, routed `Win+V` to native Cutefish Clipboard History + added `Win+L` lock, tightened input udev permissions to `0660`, hardened `motius-boot-apply.sh` / `common.sh` / `motius-webapps-ui.c`, and added automated pre/post-build release gate (`scripts/verify-release.sh`).

## [1.1.1] — Wallpapers, Icons & Shortcuts Polish
### Fixed
- **Windows Key & Global Shortcuts (`motiusd`):** Moved udev input rule from priority `90` to `65` (`65-cutefish-spotlight-input.rules`, ahead of `70-uaccess.rules`) and added dynamic Wayland/DBus environment detection + singleton locking + XDG autostart fallback so tapping **`Win`** reliably opens **Motius Spotlight** alongside `Win+V`, `Win+B`, `Win+G`, `Win+Shift+S`, `Win+E`, `Win+I`, `Win+X`, `Win+R`, and `Ctrl+Shift+Esc`.
- **Missing App Icons:** Created 8 custom Cutefish-matched rounded-squircle SVG icons (`motius-store`, `motius-update`, `motius-wallpaper`, `motius-lite`, `motius-webapps`, `motius-welcome`, `motius-bench`, `motius-clip`), bundled `papirus-icon-theme`, and updated `Cutefish/index.theme` inheritance to `hicolor,Papirus,Adwaita` (zero missing icons OS-wide).
### Added
- **31 Curated 4K Wallpapers:** Expanded from 12 to 31 built-in 4K wallpapers (29 static + 2 live video loops), adding *Patagonia Mirror*, *Aurora Lofoten Village*, *Alpine Valley*, *Autumn Dolomites*, *Misty Coastal Cove*, *Sunlit Pine Forest*, *Peach Copper Silk*, *Yosemite Valley*, *Matterhorn Reflection*, *Lake Louise*, *Mount Shasta*, *Deep Nebula*, *Kyoto Bamboo*, *Golden Mist*, *Sunset Clouds*, *Canyon Sunrise*, *Obsidian Waves*, *Pearl Pastel Silk*, and *Aurora Glass Mesh*.
- **Dynamic Wallpaper Studio:** `motius-wallpaper-ui` now auto-discovers every 4K wallpaper in `/usr/share/backgrounds/cutefishos/` with instant HiDPI thumbnails.

## [1.1.0] — Ultimate Edition
### Added
- Replaced Python hotkey daemon (~28 MB) with pure-C `motiusd` (~1.5 MB RSS, 19 KB binary).
- Native GTK3 C apps: **Clipboard History (`Win+V`)**, **Motius Web Apps**, **First-Boot Welcome & Starter Packs**, **Live RAM Flex & Health Card (`Win+B`)**, and **1-Click OTA Rollback Snapshots** + quiet daily update notifier.
- 4-tier adaptive hardware tuner (`ultra`, `balanced`, `legacy-gpu`, `feather`) + `zstd` ZRAM up to 125% RAM.
- **Game Boost (`Win+G`)**, **Smart Screenshots (`Win+Shift+S`)**, auto-DXVK for Wine WoW64, socket-activated zero-driver Wi-Fi printing (`cups.socket` + `avahi` + `ipp-usb`), full GStreamer/FFmpeg/Bluetooth codecs, and Windows-metric fonts.
- 12 curated 4K wallpapers including *Emerald Aurora Fjord* and *Dolomite Lake*.

## [1.0.3] — Legacy GPU & Standalone Store
### Fixed
- Removed `nouveau.atomic=1` kernel parameter that prevented 2010–2012 NVIDIA laptops (e.g. Dell Latitude E6510) from booting cleanly.
- Added automatic frame-1 rounded Lite Mode on legacy pre-2013 GPUs.
- Replaced GNOME Software with a lightweight standalone **Motius Store** synced to Light/Dark Mode at 0 MB idle RAM.

## [1.0.1] — Serverless OTA & Efficiency
### Added
- 1-click serverless **Motius Updater** pulling directly from GitHub Releases with SHA-256 verification.
- Pre-loaded Intel, Realtek, Atheros, and AMD firmware + CPU microcode + MGLRU + LZ4 fast boot + **Motius Lite Mode**.

## [1.0.0] — Initial Release
- Initial MotiusOS branding on Debian 13 Trixie + Cutefish Wayland, 4K Light & Dark static + live video wallpapers, native Wayland Spotlight Search, and Universal App Compatibility (`cf-compat`).
