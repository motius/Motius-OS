# Contributing to MotiusOS

Thanks for helping make **MotiusOS** the fastest, cleanest open-source desktop for every PC!

## Ways to Contribute
- **Test on Old & Unique Hardware:** Open a Bug Report with your laptop/desktop model, GPU (`lspci | grep -iE 'vga|3d'`), RAM size, and what worked or broke.
- **Improve Native C Tools (`src/`):** All MotiusOS utilities compile cleanly on Debian 13 (Trixie) with `gcc -O2 -Wall -Wextra` and `libgtk-3-dev` — zero Electron, zero heavy background runtimes.
- **Suggest Features:** Keep our core rules in mind:
  1. **0 MB idle overhead** for optional features and compatibility layers.
  2. **Clean, minimalist UI** — solid crisp Light (`#FFFFFF`) and Dark (`#1B1E26`) surfaces for utility windows, authentic Liquid Glass for desktop shell components.
  3. **Works on 2 GB RAM / 2008+ PCs** without sacrificing beauty on modern hardware.

## Building Native Binaries Locally (Debian 13)
```bash
sudo apt install build-essential libgtk-3-dev pkg-config
gcc -O2 -Wall -Wextra -o motiusd src/motiusd.c
gcc -O2 -Wall -Wextra -o motius-bench-ui src/motius-bench-ui.c $(pkg-config --cflags --libs gtk+-3.0) -lm
```
