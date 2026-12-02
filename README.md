# [Vampire Guide](https://vprover.github.io/vampireGuide)

An online guide and playground for the first-order theorem prover Vampire.

The Guide uses [Vampire WASM](https://github.com/jackeown/vampire-wasm) for the browser prover and [TPTP Manim](https://github.com/jackeown/tptp-manim) for the concept animations. GitHub Pages installs the pinned artifacts listed in `extracted-assets.env` before building the site.

For local development, install the same artifacts before starting Docusaurus:

```sh
./scripts/install-extracted-assets.sh
cd docusaurus-site
npm ci
npm start
```

Set `VAMPIRE_WASM_ARCHIVE` to an absolute path to a local `vampire-wasm.zip` bundle and `TPTP_MANIM_DIR` to an absolute path to a local animation checkout to develop against unpublished changes.
