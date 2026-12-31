<div align="center">

<br />

<img src="assets/motius-logo-animated.svg" alt="MotiusOS Logo" width="112" />

# MotiusOS

### *One desktop. Every app. Any PC.*

**Created & maintained by Ignatius — Lead Developer at [motius.dev](https://motius.dev)**

A fast, lightweight, **liquid-glass Linux desktop** built on **Debian 13 (Trixie)** and **native Wayland** — engineered to revive 2 GB laptops from 2008 and fly on modern gaming rigs with **0 MB idle compatibility overhead**.

<br />

[![Official Site](https://img.shields.io/badge/Motius%20Studios-Official%20Website-38BDF8?style=for-the-badge&logo=googlechrome&logoColor=white)](https://motius.github.io/Motius-OS/)
[![Buy Me a Soda](https://img.shields.io/badge/Buy%20Me%20a%20Soda-Keep%20MotiusOS%20$0-10B981?style=for-the-badge&logo=heart&logoColor=white)](https://buymesoda.com/lllcuDCr25N1a1peiKOCl22Oaf13)
[![Total Downloads](https://img.shields.io/github/downloads/motius/Motius-OS/total?style=for-the-badge&color=0EA5E9&label=Downloads)](https://motius.github.io/Motius-OS/#download)
[![Latest Release](https://img.shields.io/github/v/release/motius/Motius-OS?style=for-the-badge&logo=github&color=2B8ADA&label=Latest%20Release)](https://github.com/motius/Motius-OS/releases/latest)
[![Debian 13](https://img.shields.io/badge/Base-Debian%2013%20Trixie-A81D33?style=for-the-badge&logo=debian&logoColor=white)](https://www.debian.org/)
[![Wayland](https://img.shields.io/badge/Display-Native%20Wayland-0EA5E9?style=for-the-badge)](https://wayland.freedesktop.org/)
[![License](https://img.shields.io/badge/License-MIT-10B981?style=for-the-badge)](LICENSE)

<br />

[**Download `v1.3.0`**](https://motius.github.io/Motius-OS/#download) &nbsp;&bull;&nbsp; [**Release Versions**](#-release-versions) &nbsp;&bull;&nbsp; [**Buy Me a Soda**](https://buymesoda.com/lllcuDCr25N1a1peiKOCl22Oaf13) &nbsp;&bull;&nbsp; [**4K Wallpapers**](#-31-curated-4k--live-video-wallpapers) &nbsp;&bull;&nbsp; [**Native Apps**](#-native-c-utility-suite) &nbsp;&bull;&nbsp; [**Shortcuts**](#-windows-familiar-shortcuts) &nbsp;&bull;&nbsp; [**Install Guide**](#-installation) &nbsp;&bull;&nbsp; [**Changelog**](CHANGELOG.md)

<br />

<br />

<table>
  <tr>
    <td align="center">
      <strong>Support MotiusOS &mdash; Keep It $0 Forever</strong><br />
      <a href="https://buymesoda.com/lllcuDCr25N1a1peiKOCl22Oaf13"><img src="https://img.shields.io/badge/Buy%20Me%20a%20Soda-Tip%20Any%20Amount-10B981?style=for-the-badge&logo=heart&logoColor=white" alt="Buy Me a Soda" /></a><br /><br />
      <sub>MotiusOS is 100% free &amp; open source with zero ads, paywalls or subscriptions. If it revived your old PC, you can optionally <b>buy Ignatius a soda</b> to fund old test laptops &amp; faster updates &mdash; no account needed.</sub>
    </td>
  </tr>
</table>

<br />

<img src="assets/hero-banner.jpg" alt="MotiusOS 1.3.0 Liquid Glass Desktop" width="100%" />

<sub><em>MotiusOS 1.3.0 &bull; Liquid-glass Wayland desktop on Debian 13 &bull; Try live from USB without installing!</em></sub>

</div>

<br />

---

## Why MotiusOS?

Microsoft told millions of perfectly working PCs they were "too old" for Windows 11. Other modern desktops either eat 4+ GB of RAM at idle, hide behind paywalls, or break the moment you double-click a Windows `.exe` or Android `.apk`.

**MotiusOS 1.3.0** solves all of it — **100% free & open source forever**:

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Real Liquid Glass &mdash; Or Auto Lite Mode</h3>
      <p>Frosted translucency across the Dock, Control Center, and Spotlight on modern GPUs — and automatic frame-1 crisp rounded <strong>Lite Mode</strong> on pre-2013 legacy GPUs and 2 GB laptops.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Double-Click Any App Format</h3>
      <p>Run <code>.exe</code>, <code>.msi</code>, <code>.apk</code>, <code>.dmg</code>, <code>.deb</code>, <code>.rpm</code>, <code>.AppImage</code>, and <code>.flatpakref</code> directly from Files. Every compatibility layer sleeps at <strong>0 MB idle RAM</strong> until you launch an app.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>19 KB Pure-C Speed Engine</h3>
      <p>Zero Python background daemons. Zero Electron bloat. Native C global hotkeys (<code>motiusd</code>), Linux 6.12 MGLRU, <code>zstd</code> ZRAM up to 125% RAM, and socket-activated Wi-Fi printing (<code>0 MB</code> idle).</p>
    </td>
    <td width="50%" valign="top">
      <h3>1-Click OTA Updates + Rollback</h3>
      <p>Update MotiusOS straight from GitHub Releases inside <strong>Motius Updater</strong> with SHA-256 + Ed25519 signature verification and automatic pre-update snapshots so you can roll back in one click anytime.</p>
    </td>
  </tr>
</table>

<br />

---

## 📦 Release Versions

**Current version: `v1.3.0` — The Motius Era** &nbsp;&bull;&nbsp; Full history lives in the [CHANGELOG](CHANGELOG.md) &nbsp;&bull;&nbsp; Published builds appear on the [**GitHub Releases page**](https://github.com/motius/Motius-OS/releases)

| Version | Release | Status | Highlights |
| :--- | :--- | :--- | :--- |
| [**`v1.3.0`**](CHANGELOG.md#130--the-motius-era) | The Motius Era | **Latest** | Parrot-class security suite (`motius-security`), animated Motius logo, Buy Me Soda donations, complete Motius branding across binaries, paths and docs, mandatory Ed25519 OTA signing |
| [**`v1.2.4`**](CHANGELOG.md#124--universal-compatibility-hotfix) | Universal Compatibility Hotfix | Superseded | Windows/macOS/Android compatibility fixes — Wine prefix self-heal, Darling `/Applications` sync, Waydroid Binder on Debian 13, 8/8 E2E app tests |
| [**`v1.2.3`**](CHANGELOG.md#123--rock-solid-edition) | Rock-Solid Edition | Superseded | 60 MB slim initrd, signed Secure Boot, Cutefish pinning, async Motius Store rewrite, legacy NVIDIA fixes, lid-wake & shutdown fixes |
| `v1.2.2` | — | Superseded | Menu/focus-steal fix, native GTK3 Store, 32+64-bit Wine, Waydroid NVIDIA fix, Secure Boot, RAID initramfs, NTFS, Chromebook audio |
| `v1.2.1` | — | Superseded | Full build scripts, compatibility handlers, GPU helper and community bug fixes |
| [**`v1.1.1`**](CHANGELOG.md#111--wallpapers-icons--shortcuts-polish) | Wallpapers, Icons & Shortcuts Polish | Superseded | 31 curated 4K wallpapers, dynamic Wallpaper Studio, custom squircle app icons, reliable `Win` key shortcuts |
| [**`v1.1.0`**](CHANGELOG.md#110--ultimate-edition) | Ultimate Edition | Superseded | 19 KB pure-C `motiusd` daemon, native GTK3 utility suite, 4-tier hardware tuner, Game Boost, Smart Screenshots |
| [**`v1.0.3`**](CHANGELOG.md#103--legacy-gpu--standalone-store) | Legacy GPU & Standalone Store | Superseded | Legacy NVIDIA boot fix, automatic Lite Mode on pre-2013 GPUs, standalone Motius Store |
| [**`v1.0.1`**](CHANGELOG.md#101--serverless-ota--efficiency) | Serverless OTA & Efficiency | Superseded | 1-click Motius Updater from GitHub Releases with SHA-256 verification, Lite Mode, MGLRU |
| [**`v1.0.0`**](CHANGELOG.md#100--initial-release) | Initial Release | Superseded | First MotiusOS release on Debian 13 + Cutefish Wayland, 4K wallpapers, Spotlight search, universal app compatibility |

> **Upgrading:** install the current build, then use **Motius Updater** (`motius update`) for 1-click OTA updates with automatic rollback snapshots — no reinstall needed. Older versions remain documented in the [CHANGELOG](CHANGELOG.md) for reference.

<br />

---

## 31 Curated 4K & Live Video Wallpapers

MotiusOS ships **29 razor-sharp 4K static wallpapers** plus **2 seamless hardware-accelerated 4K live video loops** and custom `.mp4`/`.webm`/`.mkv` video uploads inside **Motius Wallpaper Studio** — and all 31 appear natively inside Cutefish Settings.

<p align="center">
  <img src="assets/gallery-wallpapers.jpg" alt="MotiusOS 31 Curated 4K Wallpapers Gallery" width="100%" />
</p>

| Signature Light Mode (Frosted Pearl) | Signature Dark Mode (Deep Obsidian) |
| :---: | :---: |
| <img src="assets/motius-light-preview.jpg" alt="MotiusOS Light Mode 4K" /> | <img src="assets/motius-dark-preview.jpg" alt="MotiusOS Dark Mode 4K" /> |

<details>
<summary><strong>View full list of all 31 built-in 4K wallpapers</strong></summary>
<br />

- **Live 4K Video Loops:** `Motius Light (4K Live)`, `Motius Dark (4K Live)` + unlimited custom `.mp4`/`.webm`/`.mkv`/`.mov` uploads
- **Aurora & Night:** `Emerald Aurora Fjord`, `Aurora Lofoten Village`, `Twilight Alpine Peaks`, `Deep Nebula`, `Aurora Glass Mesh`
- **Alpine & Mountains:** `Patagonia Mirror`, `Alpine Valley`, `Dolomite Glacial Lake`, `Autumn Dolomites`, `Mount Fuji Dawn`, `Yosemite Valley`, `Matterhorn Reflection`, `Lake Louise`, `Mount Shasta`
- **Coasts, Forests & Deserts:** `Misty Coastal Cove`, `Golden Pacific Coast`, `Mojave Dunes`, `Sunlit Pine Forest`, `Kyoto Bamboo`, `Golden Mist Sunrise`, `Sunset Clouds`, `Canyon Sunrise`
- **Liquid Glass & Minimal Silk:** `Motius Light`, `Motius Dark`, `Sapphire Glass`, `Arctic Glass`, `Obsidian Waves`, `Pearl Pastel Silk`, `Peach Copper Silk`

</details>

<br />

---

## Native C Utility Suite

Every custom MotiusOS app is compiled to a tiny **19–43 KB native C / GTK3 Wayland binary**, syncs automatically to Cutefish Light & Dark Mode, and leaves **0 MB** running when closed.

<p align="center">
  <img src="assets/apps-showcase.png" alt="MotiusOS Native C Utility Apps Suite" width="100%" />
</p>

- **Motius Store** — Browse and 1-click install 2,800+ live Flathub & Debian apps (Spotify, Steam, OBS, VLC, Roblox/Sober, and more) at 0 MB idle.
- **Motius Updater** — One-click serverless OTA updates straight from GitHub Releases, offline `.motiusupdate` support, automatic pre-update rollback snapshots, and a quiet daily update check.
- **Motius Wallpaper Studio** — Switch across all 31 built-in 4K wallpapers, toggle Auto Light/Dark sync, or upload your own looping video wallpapers.
- **Motius Web Apps** — Turn ChatGPT, Spotify, Netflix, Google Docs, WhatsApp, Xbox Cloud, or any website into a standalone Dock & Spotlight app with zero Electron RAM overhead.
- **Clipboard History (`Win+V`)** — Zero-CPU Wayland clipboard watcher (`wl-paste --watch`) with instant keyboard-driven search.
- **Motius Flex & Health Card (`Win+B`)** — Live RAM vs Windows 11 benchmark, ZRAM compression pool, cold boot time, adaptive hardware tier, privacy shield, 1-click Copy Flex Stats, and **Auto-Repair**.
- **Lite Mode & Game Boost (`Win+G`)** — Instantly pause live wallpapers, cut GPU blur, freeze background noise, and wrap games with `gamemoderun` for maximum FPS.
- **First-Boot Welcome** — 60-second theme, wallpaper, and optional Starter Pack picker (*Everyday*, *PC Gaming*, *Creator Studio*, *Developer*) while keeping the base install 100% bloat-free.

<br />

---

## Performance & Minimum Requirements

<p align="center">
  <img src="assets/ram-comparison.png" alt="MotiusOS vs Windows 11 RAM Usage and Minimum Requirements" width="100%" />
</p>

MotiusOS automatically classifies your hardware on every boot in `<40 ms` (`motius-hw-tune`):

| Tier | Detected Hardware | Automatic Tuning |
| :--- | :--- | :--- |
| **`ultra`** | Modern GPU + 6+ GB RAM | Full Liquid Glass, 4K Live Wallpapers, `zstd` ZRAM, BBR networking |
| **`balanced`** | Modern GPU + 2.5–6 GB RAM | Full Liquid Glass + 125% `zstd` ZRAM turbo + MGLRU |
| **`legacy-gpu`** | Pre-2013 Intel / NVIDIA / AMD GPUs | Automatic frame-1 clean rounded **Lite Mode** (zero compositor lag) |
| **`feather`** | &le;1.6 GB RAM antique PCs | Extra `zstd` ZRAM + automatic safety swapfile + Lite Mode |

<br />

---

## Universal App Compatibility

| Ecosystem | Supported Formats | Engine | Idle RAM |
| :--- | :--- | :--- | :---: |
| **Linux Native** | `.deb`, `.AppImage`, `.flatpak`, `.flatpakref`, `.rpm`, `.jar`, `.sh` | APT, Flatpak/Flathub, FUSE 2/3, Distrobox | `0 MB` |
| **Windows & PC Games** | `.exe`, `.msi`, `.bat`, `.cmd`, `.lnk` | Wine 10 WoW64, auto-DXVK, GameMode, Steam/Heroic | `0 MB` |
| **Android** | `.apk`, `.xapk`, `.apkm` | Waydroid multi-window (on-demand) | `0 MB` |
| **macOS (Preview)** | `.dmg`, `.pkg`, `.app` | Darling Preview (on-demand) | `0 MB` |
| **Web Apps** | Any URL (`ChatGPT`, `Spotify`, `Netflix`…) | Standalone Chromium `--app` | `0 MB` |
| **Archives** | `.zip`, `.7z`, `.rar`, `.tar.*`, `.iso`, `.cab` | `bsdtar`, `7zip`, `unrar-free`, `zstd` | `0 MB` |

<br />

---

## Windows-Familiar Shortcuts

Powered by the 19 KB pure-C `motiusd` daemon (~1.5 MB RSS, 0% idle CPU):

| Shortcut | Action |
| :--- | :--- |
| **Tap `Win` / `Super`** *(or `Alt + Space`)* | Open **Motius Spotlight** (instant search & calculator) |
| **`Win + V`** | Open **Clipboard History** |
| **`Win + B`** | Open **Motius Flex & Health Card** |
| **`Win + G`** | Toggle **Auto Game Boost** (Max FPS) |
| **`Win + Shift + S`** | **Smart Screenshot** (saves to `~/Pictures/Screenshots` + copies to clipboard) |
| **`Ctrl + Shift + Esc`** | Open **System Monitor** (Task Manager) |
| **`Win + E`** / **`Win + I`** / **`Win + X`** / **`Win + R`** | **Files** / **Settings** / **Terminal** / **Spotlight Run** |

<br />

---

---

## Support MotiusOS (Keep It $0 Forever)

MotiusOS will **never** lock features behind a paywall, add forced telemetry, or show desktop ads.
If MotiusOS revived an old laptop or saved you from buying a new PC, you can optionally **buy Ignatius a soda** — every tip helps buy old 2008–2016 test laptops, fix hardware drivers, and ship faster updates:

<p align="center">
  <a href="https://buymesoda.com/lllcuDCr25N1a1peiKOCl22Oaf13"><img src="https://img.shields.io/badge/Buy%20Me%20a%20Soda-Any%20Amount-10B981?style=for-the-badge&logo=heart&logoColor=white" alt="Buy Me a Soda" /></a>
</p>

<p align="center">
  <em>Tips via <b>Buy Me Soda</b> &bull; no account, no subscription &bull; leave a note with your tip and it may appear in the next release notes!</em>
</p>

<br />

## 🔐 Parrot-Class Security Suite (`motius-security`)

MotiusOS ships a **Parrot OS-style security toolkit** on top of its lightweight desktop — every tool comes straight from the official Debian 13 repositories and stays at the latest version with one command.

```bash
sudo motius-security list                 # Browse the 8 toolkit categories
sudo motius-security install hardening    # Defensive baseline (recommended first)
sudo motius-security install all          # Full Parrot-class toolkit (59 packages)
sudo motius-security harden               # AppArmor + UFW firewall + fail2ban + auditd
sudo motius-security audit                # Lynis + rkhunter + ClamAV self-audit
sudo motius-security update               # Latest packages: full-upgrade + autoremove
```

| Category | Tools |
|---|---|
| 🛡️ **Hardening** | `apparmor` `auditd` `ufw` `fail2ban` `usbguard` `lynis` `rkhunter` `chkrootkit` `clamav` `debsums` `needrestart` |
| 🔎 **Reconnaissance** | `nmap` `masscan` `netdiscover` `dnsrecon` `theHarvester` `whois` `bind9-dnsutils` `net-tools` `traceroute` |
| 🌐 **Web App Analysis** | `nikto` `sqlmap` `gobuster` `dirb` `wapiti` `whatweb` `curl` `httpie` |
| 🔑 **Password Auditing** | `john` `hashcat` `hydra` `crunch` `cewl` |
| 📡 **Wireless** | `aircrack-ng` `kismet` `reaver` `wifite` `macchanger` |
| 🐍 **Sniffing & Spoofing** | `wireshark` `tcpdump` `bettercap` `responder` `dsniff` `ngrep` |
| 🔍 **Forensics** | `sleuthkit` `binwalk` `testdisk` `foremost` `dc3dd` |
| 🕵️ **Privacy & Anonymity** | `tor` `torbrowser-launcher` `proxychains4` `keepassxc` `veracrypt` `gnupg` `mat2` `secure-delete` |

**Keeping everything at the latest version** — `sudo motius-security update` performs `apt update && full-upgrade` so the base OS *and* toolkit always track the newest packages Debian ships, security patches included.

> **Ethical use:** these tools are for auditing **your own** machines and authorized engagements — the same rule that applies on Parrot OS.

<details>
<summary><strong>How the hardening baseline works</strong></summary>

- **AppArmor** — mandatory access control enforced for confined services
- **UFW firewall** — default-deny inbound / allow-outbound (SSH is permitted automatically if present)
- **fail2ban** — brute-force protection for network services
- **auditd** — kernel-level audit logging for post-incident review
- **`usbguard` is deliberately *not* auto-enabled** (it can lock out your own keyboard). The tool prints the exact 2-step command to enable it safely yourself.

</details>

<br />

## 🚀 Publishing Signed OTA Updates (read this before your first release)

OTA signature verification is **mandatory** on installed systems: `motius-update` refuses
unsigned or wrongly-signed tarballs. The `release-signing.pub` inherited in this repo
belongs to the pre-fork project — you don't hold its private half — so **generate your own
keypair once, before building/publishing your first release**:

```bash
scripts/gen-release-key.sh        # creates ~/.motius-keys/ota-signing-ed25519.key
                                  # and rotates system/etc/motius/release-signing.pub
git add system/etc/motius/release-signing.pub && git commit -m "Rotate OTA signing key"
```

Then build & publish releases with `scripts/build-motius-update.sh` (signs automatically
using that key) and upload `manifest.json`, `motius-update-latest.tar.gz` and the `.sig`
to a GitHub release. Installed systems will verify against the rotated public key.
Keep the private key out of git, forever.

<details>
<summary><strong>Building the ISO from this repo</strong></summary>

The repo's `system/` tree maps 1:1 onto live-build's `config/includes.chroot/` overlay:

1. Initialize a live-build workspace from a Debian 13 / Cutefish base (or unpack the
   upstream base ISO — the layout matches).
2. `rsync -a system/ <workspace>/config/includes.chroot/` after **removing stale
   pre-fork files** from the base image.
3. Compile the native C utilities: `cd src && make` → install the 11 binaries into
   `usr/libexec/cutefish-compat/` and `usr/bin/` as per `src/Makefile`.
4. Repack the ISO (the reference flow in `scripts/wsl-fast-iso.sh` uses `xorriso`;
   override `MOTIUS_SRC_ISO_DIR`, `MOTIUS_CHROOT_DIR`, `MOTIUS_OUT_DIR` to point at
   your own workspace instead of the original author's `/mnt/d/...` paths).
5. Validate with `MOTIUS_BUILD_ROOT=<workspace> scripts/verify-release.sh --pre-build`.

</details>

<br />

## Installation

1. Download **`motius-os-1.3.0-amd64.iso`** (1.85 GB) free from the [**Official Motius Studios Site**](https://motius.github.io/Motius-OS/#download) or the [**GitHub Releases page**](https://github.com/motius/Motius-OS/releases) — see [**Release Versions**](#-release-versions) above for every version.
2. Copy the ISO onto a [**Ventoy**](https://www.ventoy.net/) USB drive *(recommended — drag & drop, no reflashing)*, or flash it with **Rufus** / **BalenaEtcher**.
3. Boot from USB to try the complete Live Desktop immediately or launch **Install MotiusOS** (supports clean install or dual-booting alongside Windows).
4. Once installed, open **Motius Updater** anytime to install future updates in 1 click without reinstalling.

<details>
<summary><strong>Full <code>motius</code> CLI Reference</strong></summary>

```bash
motius status              # View active compatibility layers & RAM usage
motius bench [--cli]       # Open Live RAM vs Windows 11 Flex & Health Card (Win+B)
motius clip                # Open Wayland Clipboard History (Win+V)
motius webapps             # Turn any website into a standalone Dock app (0 MB idle)
motius welcome             # Open First-Boot Welcome & Starter App Packs
motius boost [on|off|run]  # Toggle Game Boost / Max-FPS Mode (Win+G)
motius shot [--full]       # Smart Screenshot to ~/Pictures/Screenshots + Clipboard
motius store               # Open Motius Store (Flathub + Debian APT)
motius update [rollback]   # 1-click OTA Updater & Rollback Snapshots
motius wallpaper           # Open 31-Wallpaper 4K Static & Live Video Studio
motius lite [on|off]       # Toggle Lite / Max-FPS efficiency mode
motius spotlight           # Open liquid-glass Motius Search
motius enable gaming       # Install Steam, Heroic, DXVK & Proton stack
motius enable android      # Enable on-demand Waydroid Android layer
motius doctor --fix        # Self-healing audio, Wi-Fi, GPU, ZRAM & package doctor
sudo motius-security install hardening  # Parrot-class baseline: AppArmor, UFW, fail2ban, Lynis, ClamAV
motius boot-win            # One-shot UEFI reboot into Windows
```

</details>

<details>
<summary><strong>Hardware & Old PC Support Highlights</strong></summary>

- **Pre-loaded Firmware & Microcode:** Broad Intel, Realtek, Qualcomm/Atheros, and AMD Wi-Fi & GPU firmware + `intel-microcode` & `amd64-microcode`.
- **Legacy Laptop Safe:** Removes broken `nouveau.atomic=1` flags for 2010–2012 NVIDIA laptops (e.g. Dell Latitude E6510 / NVS 3100M), includes Elan Chromebook I2C touchpad fixes, and auto-enables Lite Mode on legacy GPUs.
- **Zero-Driver Printing & Full Codecs:** Socket-activated `cups.socket` + `avahi` + `ipp-usb` (0 MB idle), complete GStreamer + FFmpeg + Bluetooth audio codecs, and Windows-metric fonts (`fonts-liberation`, `fonts-crosextra-carlito`).

</details>

<details>
<summary><strong>Source Code Layout</strong></summary>

The native C source files powering MotiusOS's hotkey daemon and GTK3 Wayland utility suite live directly in [`src/`](src/):
- [`src/motiusd.c`](src/motiusd.c) — 19 KB pure-C Linux `evdev` global hotkey daemon
- [`src/cf-spotlight-ui.c`](src/cf-spotlight-ui.c) — Liquid-glass native Wayland Spotlight search
- [`src/motius-wallpaper-ui.c`](src/motius-wallpaper-ui.c) & [`src/motius-wallpaper-daemon.c`](src/motius-wallpaper-daemon.c) — 4K Static & Live Video Wallpaper Studio + Wayland video surface daemon
- [`src/motius-update-ui.c`](src/motius-update-ui.c) — 1-click GitHub Releases OTA Updater with Rollback UI
- [`src/motius-clip-ui.c`](src/motius-clip-ui.c) — Searchable Wayland Clipboard History (`Win+V`)
- [`src/motius-webapps-ui.c`](src/motius-webapps-ui.c) — Zero-bloat Web Apps Studio
- [`src/motius-bench-ui.c`](src/motius-bench-ui.c) — Live RAM Flex & System Health Card (`Win+B`)
- [`src/motius-welcome-ui.c`](src/motius-welcome-ui.c) — First-Boot Welcome & Optional Starter Packs

</details>

---

<div align="center">

Built on **Debian 13 (Trixie)** & **Cutefish Wayland** &bull; Open Source under the [MIT License](LICENSE)

Crafted by **Ignatius** &mdash; Lead Developer at [motius.dev](https://motius.dev)

If MotiusOS revived an old laptop or saved you from buying a new PC, consider starring the repo &#11088;

</div>

---

### MotiusOS Links
- **Official Website (Motius Studios):** https://motius.github.io/Motius-OS/
- **GitHub Repository:** https://github.com/motius/Motius-OS
- **Release Versions:** https://github.com/motius/Motius-OS/releases
- **Changelog:** [CHANGELOG.md](CHANGELOG.md)
- **Buy Me a Soda (Voluntary Tips):** https://buymesoda.com/lllcuDCr25N1a1peiKOCl22Oaf13
