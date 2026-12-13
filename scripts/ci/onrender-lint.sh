#!/usr/bin/env bash
# ESLint over the <onRender> JS of modules/crowdaq-widget.xml (ci.yaml: `plugin test`).
# scripts/extract-onrender.mjs writes the CDATA block to build/onrender.js; the CMS still
# reads the inline copy, so this is a lint-only round trip.
. "$(dirname "$0")/lib.sh"

ci_npm_tools "$CI_TMP/lint-tools" eslint@8.57.1

node scripts/extract-onrender.mjs
eslint --max-warnings=0 build/onrender.js
