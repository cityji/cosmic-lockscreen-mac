#!/usr/bin/env bash
# Build the patched cosmic-greeter. Matches Pop!_OS 24.04 cosmic-greeter 1.11.0 (commit 20af063).
# Needs: rust, libclang-dev libdav1d-dev libinput-dev libpam0g-dev libwayland-dev libxkbcommon-dev pkg-config
set -euo pipefail
REV="${REV:-20af063}"
here="$(cd "$(dirname "$0")" && pwd)"
[ -d cosmic-greeter ] || git clone https://github.com/pop-os/cosmic-greeter.git
cd cosmic-greeter && git checkout -q "$REV" && git checkout -q -- . && git apply "$here/cosmic-greeter-lockscreen.patch"
cargo build --release
strip target/release/cosmic-greeter -o "$here/cosmic-greeter-mac"
echo "built: $here/cosmic-greeter-mac"
