#!/bin/bash
# Checks that Xcode, an iPhone simulator and the simctl features the skill uses are available.
# Read-only: it never boots or changes a simulator.
# Exit codes: 0 ready, 1 something is missing, 2 bad usage.
set -euo pipefail

usage() {
  echo "Usage: doctor.sh"
  echo "Set DOCTOR_TIMEOUT to change the per-command limit in seconds (default 60)."
}

case "${1:-}" in
  "") ;;
  -h|--help) usage; exit 0 ;;
  *) usage >&2; exit 2 ;;
esac

limit="${DOCTOR_TIMEOUT:-60}"
case "$limit" in
  ""|*[!0-9]*|0*) echo "DOCTOR_TIMEOUT must be a whole number of seconds above 0." >&2; exit 2 ;;
esac

out="$(mktemp "${TMPDIR:-/tmp}/swiftui-reshoot-doctor.XXXXXX")"
pid=""
cleanup() {
  if [ -n "$pid" ]; then kill "$pid" 2>/dev/null || true; fi
  rm -f "$out"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

problems=0
ok()   { printf '  ok       %s\n' "$1"; }
fail() { printf '  MISSING  %s\n' "$1"; problems=$((problems + 1)); }
die()  { printf '\nNot ready: %s\n' "$1" >&2; exit 1; }

# Runs a command with its output in $out. A stuck simulator service makes simctl hang
# forever, and macOS has no `timeout` command.
run() {
  local start=$SECONDS status=0
  "$@" >"$out" 2>&1 </dev/null &
  pid=$!
  while kill -0 "$pid" 2>/dev/null; do
    if [ $((SECONDS - start)) -ge "$limit" ]; then
      kill "$pid" 2>/dev/null || true
      pid=""
      die "'$*' did not answer within ${limit}s. The Mac may be overloaded or the simulator service stuck. Close other simulators or builds, then try again."
    fi
    sleep 0.1
  done
  wait "$pid" || status=$?
  pid=""
  return "$status"
}

echo "Xcode"
command -v xcrun >/dev/null 2>&1 || die "xcrun was not found. Install Xcode from the App Store."
run xcodebuild -version || { cat "$out" >&2; die "xcodebuild failed. Install Xcode, open it once, and select it with xcode-select."; }
sed 's/^/  /' "$out"

echo
echo "iPhone simulators"
run xcrun simctl list devices available || { cat "$out" >&2; die "simctl could not list simulators."; }
iphones="$(awk '/^-- / { os = $0; gsub(/^-- | --$/, "", os) } /^ +iPhone/ { sub(/^ +/, ""); print "  " os "  " $0 }' "$out")"
if [ -n "$iphones" ]; then
  printf '%s\n' "$iphones"
else
  fail "no iPhone simulator. Add one in Xcode, under Settings > Components."
fi

echo
echo "simctl features"
# check <subcommand> <word its help must contain>...
check() {
  local sub="$1" word
  shift
  run xcrun simctl help "$sub" || true
  for word in "$@"; do
    # Not grep -w, which would find "large" inside "extra-extra-large".
    if grep -Eq -- "(^|[^[:alnum:]_-])$word(\$|[^[:alnum:]_-])" "$out"; then ok "$sub: $word"; else fail "$sub: $word"; fi
  done
}
check status_bar override clear --time --batteryState --batteryLevel
check ui appearance light dark content_size large extra-extra-large accessibility-extra-extra-extra-large
check io screenshot --type
check openurl URL
check launch --terminate-running-process

echo
if [ "$problems" -gt 0 ]; then
  die "$problems problem(s) found above."
fi
echo "Ready."
