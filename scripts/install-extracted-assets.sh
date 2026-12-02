#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

source extracted-assets.env
static="$PWD/docusaurus-site/static"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

mkdir "$work/wasm" "$work/animations"
if [[ -n "${VAMPIRE_WASM_DIR:-}" ]]; then
  cp "$VAMPIRE_WASM_DIR/"{vampire.min.js,vampire-version.env} "$work/wasm/"
else
  release="$VAMPIRE_WASM_REPO/releases/download/v$VAMPIRE_WASM_VERSION"
  for asset in vampire.min.js vampire-version.env; do
    curl --fail --location --silent --show-error --retry 3 "$release/$asset" -o "$work/wasm/$asset"
  done
fi

if [[ -n "${TPTP_MANIM_DIR:-}" ]]; then
  cp "$TPTP_MANIM_DIR"/animations/* "$work/animations/"
else
  curl --fail --location --silent --show-error --retry 3 \
    "https://codeload.github.com/$TPTP_MANIM_REPO/tar.gz/$TPTP_MANIM_REF" \
    -o "$work/animations.tgz"
  tar -xzf "$work/animations.tgz" -C "$work/animations" --strip-components=2 --wildcards '*/animations/*'
fi

mkdir -p "$static/vampire-runner" "$static/animations"
cp "$work/wasm/vampire.min.js" "$static/vampire-runner/script.js"
cp "$work/wasm/vampire-version.env" "$static/vampire-runner/"
for concept in cnf-conversion first-order-resolution given-clause-selection; do
  cp "$work/animations/$concept.mp4" "$work/animations/$concept-poster.png" "$static/animations/"
done
