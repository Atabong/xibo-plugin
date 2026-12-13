# Sourced by the scripts/ci/*.sh lane scripts that ci.yaml names.
#
# The runners are the nadwell-ci pool ([self-hosted, nadwell]); they are persistent, so
# nothing is installed into a system path. Tools go into $RUNNER_TEMP, which the runner
# clears per job, at pinned versions. Outside a runner (a local run), a temp dir is made
# and removed on exit.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

if [ -n "${RUNNER_TEMP:-}" ]; then
  CI_TMP="$RUNNER_TEMP"
else
  CI_TMP="$(mktemp -d)"
  trap 'rm -rf -- "$CI_TMP"' EXIT
fi

# ci_npm_tools <dir> <pkg@version>...: pinned npm CLIs installed into a per-job directory,
# so the repo root carries no package.json; their bins go on PATH.
ci_npm_tools() {
  local dir="$1"
  shift
  mkdir -p "$dir"
  (cd "$dir" && npm init -y >/dev/null && npm install --no-save --no-fund --no-audit "$@")
  export PATH="$dir/node_modules/.bin:$PATH"
}
