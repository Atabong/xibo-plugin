#!/usr/bin/env bash
# Data contract: Redocly lint of the OpenAPI spec, Draft 2020-12 meta-validation of every
# event JSON Schema (ci.yaml: `plugin test`).
. "$(dirname "$0")/lib.sh"

CONTRACT=docs/current/contract

ci_npm_tools "$CI_TMP/contract-tools" @redocly/cli@1.25.5 ajv-cli@5.0.0 ajv-formats@3.0.1

redocly lint "$CONTRACT/openapi.yaml"

for f in "$CONTRACT"/events/*.json; do
  ajv compile --spec=draft2020 -c ajv-formats -s "$f"
done
