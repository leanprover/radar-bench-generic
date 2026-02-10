#!/usr/bin/env bash
set -euo pipefail

BENCH="$PWD"
REPO="$1"
OUT="$2"

cd "$REPO"

# Let the benchmark suite know that it's running in radar,
# in case it needs to do any radar-specific adjustments.
export IN_RADAR=1

# Execute the benchmark suite
if [ -f "bench" ]; then
  bench
elif [ -f "bench/run" ]; then
  bench/run
elif [ -f "scripts/bench/run" ]; then
  scripts/bench/run
elif [ -f "tests/bench/run" ]; then
  tests/bench/run
else
  echo "Could not find benchmark suite."
  exit 1
fi

# Pass on measurements to radar
if [ -f "measurements.jsonl" ]; then
  cp measurements.jsonl "$OUT"
elif [ -f "radar.jsonl" ]; then
  cp radar.jsonl "$OUT"
else
  echo "Could not find benchmark results."
  exit 2
fi
