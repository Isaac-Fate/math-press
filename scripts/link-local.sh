#!/usr/bin/env bash
set -euo pipefail

# Symlink this repo into Typst's local package directory so books can
# #import "@local/math-press:0.1.0": *
#
# Usage: scripts/link-local.sh

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dest="${HOME}/Library/Application Support/typst/packages/local/math-press/0.1.0"

mkdir -p "$(dirname "${dest}")"
ln -sfn "${root}" "${dest}"

echo "Linked math-press package:"
echo "  ${root}"
echo "  -> ${dest}"
