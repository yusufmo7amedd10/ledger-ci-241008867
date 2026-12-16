#!/usr/bin/env bash
set -e
out=$(bash scripts/generate_ledger.sh tests/sample_batches/sample.csv)
if diff <(echo "$out") tests/expected_output.txt; then
  echo "OK: ledger matches expected output"
else
  echo "FAIL: ledger differs from expected output"
  exit 1
fi
