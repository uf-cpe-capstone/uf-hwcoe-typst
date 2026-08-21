# UF HWCoE Typst Template

## Installation

Installation of a local Typst package is easiest accomplished using [`utpm` (Unofficial Typst Package Manager)](https://github.com/typst-community/utpm).

1. Install `utpm`: `cargo install utpm`

2. Link Package (with symlink): (In `hwcoe-typ/`): `utpm prj link -n` (`utpm project link --no-copy`)

3. You can now use the Typst package by importing with: `#import "@local/uf-hwcoe:0.1.0": *`
