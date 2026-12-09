#!/bin/sh
# Fetch the sources, regenerate the Lean data, check every proof, print the report.
set -eu
cd "$(dirname "$0")/.."
[ -f sources/en_kjv.json ] || tools/fetch.sh
python3 tools/numerals.py
python3 tools/generate.py > /dev/null
lake build
lake exe verify
