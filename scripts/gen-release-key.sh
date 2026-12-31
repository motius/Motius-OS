#!/usr/bin/env bash
# gen-release-key.sh — Generate a fresh Ed25519 OTA release-signing keypair for MotiusOS
#
# WHY: /etc/motius/release-signing.pub (shipped on every install) must match the
#      private key you use with build-motius-update.sh. The key shipped in this
#      repo belongs to the pre-fork GleamOS project — you do NOT have its private
#      half, so OTA tarballs you sign would fail verification on installed systems.
#
# WHAT THIS DOES:
#   1. Generates a brand-new Ed25519 keypair (never leaves your machine)
#   2. Backs up the old public key next to the new one
#   3. Rotates system/etc/motius/release-signing.pub to your new public key
#   4. Prints where build-motius-update.sh expects the private key
#
# RUN THIS ONCE, BEFORE you build/publish your first MotiusOS release.
set -euo pipefail

cd "$(dirname "$0")/.."
PUB="system/etc/motius/release-signing.pub"
KEY_DIR="${MOTIUS_KEY_DIR:-$HOME/.motius-keys}"
KEY="$KEY_DIR/ota-signing-ed25519.key"

command -v openssl >/dev/null || { echo "openssl is required" >&2; exit 1; }

if [[ -f "$KEY" ]]; then
    echo "Refusing to overwrite existing key: $KEY" >&2
    echo "(Delete it first if you really want a new keypair — it invalidates all your previous signatures.)" >&2
    exit 1
fi

mkdir -p "$KEY_DIR" && chmod 700 "$KEY_DIR"
umask 077
openssl genpkey -algorithm Ed25519 -out "$KEY"
chmod 600 "$KEY"

# Extract the public half and self-verify a round-trip signature
openssl pkey -in "$KEY" -pubout -out "${KEY}.pub"
echo "test" >/tmp/motius-keytest.$$
openssl pkeyutl -sign -inkey "$KEY" -rawin -in /tmp/motius-keytest.$$ -out /tmp/motius-keytest.$$.sig
openssl pkeyutl -verify -pubin -inkey "${KEY}.pub" -rawin -in /tmp/motius-keytest.$$ -sigfile /tmp/motius-keytest.$$.sig >/dev/null
rm -f /tmp/motius-keytest.$$ /tmp/motius-keytest.$$.sig

# Rotate the shipped public key (keep a backup of the old one)
if [[ -f "$PUB" ]]; then
    cp -f "$PUB" "${PUB}.pre-fork.bak"
    echo "Old public key backed up to ${PUB}.pre-fork.bak (delete it before publishing)"
fi
cp -f "${KEY}.pub" "$PUB"

cat <<EOF

✓ New Ed25519 OTA signing keypair generated

  Private key (KEEP SECRET, never commit): $KEY
  Public key (shipped in the ISO):          $PUB

Next steps:
  1. Commit the rotated $PUB to git.
  2. Build releases with scripts/build-motius-update.sh — it signs using $KEY
     (set SIGN_KEY in that script or symlink it to /root/.motius-keys/ in your
     build container).
  3. Installed systems verify your tarballs against the .pub above.
EOF
