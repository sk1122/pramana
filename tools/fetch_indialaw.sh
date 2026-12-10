#!/bin/sh
# The central Acts of lexifina/india-law (one Markdown file per section), shallow and sparse: about 100 MB.
set -e
cd "$(dirname "$0")/.."
git clone -q --depth 1 --filter=blob:none --sparse https://github.com/lexifina/india-law src/india-law
git -C src/india-law sparse-checkout set central/acts
