#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

source extracted-assets.env
static="$PWD/docusaurus-site/static"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

if [[ -n "${VAMPIRE_WASM_TARBALL:-}" ]]; then
  cp "$VAMPIRE_WASM_TARBALL" "$work/vampire-wasm.tgz"
else
  curl --fail --location --silent --show-error --retry 3 \
    "$VAMPIRE_WASM_REPO/releases/download/v$VAMPIRE_WASM_VERSION/vampire-wasm-$VAMPIRE_WASM_VERSION.tgz" \
    -o "$work/vampire-wasm.tgz"
fi

mkdir "$work/wasm" "$work/animations"
tar -xzf "$work/vampire-wasm.tgz" -C "$work/wasm" --strip-components=2 package/dist/
if [[ -n "${TPTP_MANIM_DIR:-}" ]]; then
  cp "$TPTP_MANIM_DIR"/animations/* "$work/animations/"
else
  curl --fail --location --silent --show-error --retry 3 \
    "https://codeload.github.com/$TPTP_MANIM_REPO/tar.gz/$TPTP_MANIM_REF" \
    -o "$work/animations.tgz"
  tar -xzf "$work/animations.tgz" -C "$work/animations" --strip-components=2 --wildcards '*/animations/*'
fi

mkdir -p "$static/vampire-runner" "$static/animations"
cp "$work/wasm/"{script.js,worker.js,vampire.js,vampire.wasm,vampire-version.env,LICENCE,AUTHORS} "$static/vampire-runner/"
if [[ -f "$work/wasm/CaDiCaL-LICENSE" ]]; then
  cp "$work/wasm/CaDiCaL-LICENSE" "$static/vampire-runner/"
fi
for concept in cnf-conversion first-order-resolution given-clause-selection; do
  cp "$work/animations/$concept.mp4" "$work/animations/$concept-poster.png" "$static/animations/"
done
