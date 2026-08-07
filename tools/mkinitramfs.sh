#!/usr/bin/env bash
set -euo pipefail
OUT=initramfs.cpio
WORK=initramfs-work
rm -rf "$WORK" "$OUT"
mkdir -p "$WORK"/bin "$WORK"/dev "$WORK"/proc "$WORK"/sys
# compile init (requires static build toolchain)
# tools/init.c is relative to repo root; when run from boot directory, adjust path
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# compile the provided init.c into WORK/bin/init
gcc -static -o "$WORK"/bin/init "$SCRIPT_DIR"/init.c
chmod +x "$WORK"/bin/init
# create device nodes (may require sudo in some environments)
sudo mknod -m 666 "$WORK"/dev/null c 1 3 || true
sudo mknod -m 666 "$WORK"/dev/console c 5 1 || true
pushd "$WORK" > /dev/null
find . | cpio -o -H newc > ../$OUT
popd > /dev/null
echo "Created $OUT"