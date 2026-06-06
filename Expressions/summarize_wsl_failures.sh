#!/usr/bin/env bash
set -euo pipefail

RESULT_DIR=${1:-/home/ubuntu/arkcompiler/lsl9/test_results/20260602_192257}
OUT="$RESULT_DIR/failure_summary.txt"
: > "$OUT"

while IFS=$'\t' read -r group case result status reason; do
  [[ "$result" == "PASS" ]] && continue
  log="$RESULT_DIR/logs/${group}_${case}.log"
  {
    echo "===== $group/$case exit=$status reason=$reason"
    if [[ -f "$log" ]]; then
      grep -E "Error|error|TypeError|SyntaxError|failed|失败|ASSERT|Assertion|Runtime|Cannot|Uncaught|Arithmetic|Range|Invalid|Panda|Exception" "$log" | tail -12 || tail -12 "$log"
    else
      echo "missing log: $log"
    fi
    echo
  } >> "$OUT"
done < "$RESULT_DIR/results.tsv"

echo "$OUT"
