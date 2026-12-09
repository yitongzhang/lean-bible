#!/bin/sh
# Fetch the two sources into sources/. Neither is kept in git.
set -eu
cd "$(dirname "$0")/.."
mkdir -p sources
curl -fsSL -o sources/en_kjv.json \
  https://raw.githubusercontent.com/thiagobodruk/bible/master/json/en_kjv.json
curl -fsSL -o sources/cross-references.zip \
  https://a.openbible.info/data/cross-references.zip
unzip -o -q sources/cross-references.zip -d sources
rm sources/cross-references.zip
ls -l sources
