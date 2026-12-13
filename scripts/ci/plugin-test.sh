#!/usr/bin/env bash
# `plugin test` (ci.yaml): the v1 plugin's checks, each a script of its own.
set -euo pipefail
here="$(dirname "$0")"
bash "$here/contract.sh"
python3 "$here/check-widget-manifest.py"
bash "$here/onrender-lint.sh"
