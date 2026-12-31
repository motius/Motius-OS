# MotiusOS v1.3.0 — The Motius Era

**One desktop. Every app. Any PC.**

MotiusOS 1.3.0 is the first fully Motius-branded release: a fast, lightweight liquid-glass Linux desktop built on **Debian 13 (Trixie)** and **native Wayland**, engineered to revive 2 GB laptops from 2008 and fly on modern gaming rigs with **0 MB idle compatibility overhead**.

## Download

- **ISO:** `motius-os-1.3.0-amd64.iso` (1.85 GB) — attach from your builder machine, or download from https://motius.github.io/Motius-OS/#download
- Flash with Ventoy (recommended), Rufus, or BalenaEtcher, then boot live from USB to try it without installing.

## What's new in 1.3.0

- **Parrot-class Security Suite** (`motius-security`): categorized 59-package toolkit from official Debian repos — hardening, recon, web analysis, password auditing, wireless, sniffing, forensics, privacy. Includes `harden` (AppArmor + UFW + fail2ban + auditd), `audit` (Lynis + rkhunter + ClamAV), and `update` for latest packages.
- **Full Motius rebrand**: binaries, services, paths and docs renamed across the system (`/etc/motius/`, `motius-*`, `motiusd`), animated Motius logo, Buy Me Soda donations.
- **Repo completeness fixes**: shipped hotkey daemon unit, default wallpapers, boot logo and os-release so fresh builds are complete and self-consistent.
- **Portable build scripts** honouring `MOTIUS_*` environment variables, plus `scripts/gen-release-key.sh` for your own Ed25519 OTA signing keypair (required before publishing signed OTA updates).

## Highlights (all versions)

- Real Liquid Glass on modern GPUs, automatic Lite Mode on pre-2013 legacy GPUs and 2 GB laptops
- Double-click `.exe`, `.msi`, `.apk`, `.dmg`, `.deb`, `.rpm`, `.AppImage` — every compat layer sleeps at 0 MB idle RAM
- 19 KB pure-C speed engine (`motiusd`), Linux 6.12 MGLRU, `zstd` ZRAM up to 125% RAM
- 1-click OTA updates from GitHub Releases with SHA-256 + Ed25519 verification and rollback snapshots
- 31 curated 4K & live video wallpapers, Windows-familiar shortcuts (`Win+V`, `Win+B`, `Win+G`, …)

## Requirements

2 GB RAM (ZRAM turbo built in) · Any 64-bit x86_64 PC from 2008+ · 12 GB storage · No TPM 2.0, no Secure Boot, no forced account, no telemetry — $0 forever.

## Verify your download

```bash
sha256sum motius-os-1.3.0-amd64.iso
# compare against SHA256SUMS.txt attached to this release
```

Full history: [CHANGELOG.md](https://github.com/motius/Motius-OS/blob/main/CHANGELOG.md) · Source: https://github.com/motius/Motius-OS
