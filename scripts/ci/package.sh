#!/usr/bin/env bash
# `plugin build` (ci.yaml): the v1 plugin release zip, the directories Xibo expects under
# custom/crowdaq/. The zip stays in the job workspace (no artifact upload).
. "$(dirname "$0")/lib.sh"

mkdir -p dist
VERSION="$(git describe --tags --always)"
zip -r "dist/crowdaq-xibo-plugin-${VERSION}.zip" \
  modules datatypes src docs/current/contract composer.json README.md LICENSE -x '*/.*'
ls -la dist/
