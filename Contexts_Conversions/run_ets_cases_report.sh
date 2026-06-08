#!/usr/bin/env bash
set -euo pipefail

ROOT="/mnt/d/work/spec/lsl6"
CASES="$ROOT/ets_cases/Conversions"
RUN="/home/ubuntu/arkcompiler/test/run.sh"
TS="$(date +%Y%m%d_%H%M%S)"
REPORT_DIR="$ROOT/test_report_$TS"
LOG_DIR="$REPORT_DIR/logs"
TMP_BASE="/tmp/arkts_ets_run_$TS"

mkdir -p "$LOG_DIR" "$TMP_BASE"

CSV="$REPORT_DIR/results.csv"
MD="$REPORT_DIR/report.md"
printf 'group,case,expected,exit_code,compiled,result,log\n' > "$CSV"

TOTAL=0
PASS=0
FAIL=0

run_one() {
  local group="$1"
  local file="$2"
  local rel="${file#$CASES/}"
  local base
  base="$(basename "$file" .ets)"
  local slug="${rel//\//__}"
  slug="${slug%.ets}"
  local work="$TMP_BASE/$slug"
  local log="$LOG_DIR/$slug.log"

  mkdir -p "$work"
  set +e
  (cd "$work" && "$RUN" "$file") > "$log" 2>&1
  local code=$?
  set -e

  local compiled="no"
  [ -f "$work/$base.abc" ] && compiled="yes"

  local expected result
  case "$group" in
    compile-fail)
      expected="compile fail"
      if [ "$code" -ne 0 ] && [ "$compiled" = "no" ]; then
        result="PASS"
      else
        result="FAIL"
      fi
      ;;
    compile-pass|compile-warn|runtime)
      expected="success"
      if [ "$code" -eq 0 ]; then
        result="PASS"
      else
        result="FAIL"
      fi
      ;;
    *)
      expected="success"
      if [ "$code" -eq 0 ]; then
        result="PASS"
      else
        result="FAIL"
      fi
      ;;
  esac

  TOTAL=$((TOTAL + 1))
  if [ "$result" = "PASS" ]; then
    PASS=$((PASS + 1))
  else
    FAIL=$((FAIL + 1))
  fi

  printf '%s,%s,%s,%s,%s,%s,%s\n' \
    "$group" "$rel" "$expected" "$code" "$compiled" "$result" "logs/$slug.log" >> "$CSV"
  printf '%s %s (%s, exit=%s, compiled=%s)\n' \
    "$result" "$rel" "$expected" "$code" "$compiled"
}

for group in compile-pass compile-fail compile-warn runtime; do
  if [ -d "$CASES/$group" ]; then
    while IFS= read -r -d '' file; do
      run_one "$group" "$file"
    done < <(find "$CASES/$group" -type f -name '*.ets' -print0 | sort -z)
  fi
done

{
  echo "# ArkTS ETS Case Test Report"
  echo
  echo "- Date: $(date -Is)"
  echo "- Runner: $RUN"
  echo "- Cases: $CASES"
  echo "- Total: $TOTAL"
  echo "- Passed: $PASS"
  echo "- Failed: $FAIL"
  echo
  echo "## Summary by Group"
  echo
  echo "| Group | Total | Passed | Failed |"
  echo "|---|---:|---:|---:|"
  for group in compile-pass compile-fail compile-warn runtime; do
    awk -F, -v g="$group" \
      'NR > 1 && $1 == g { t++; if ($6 == "PASS") p++; else f++ } END { printf "| %s | %d | %d | %d |\n", g, t + 0, p + 0, f + 0 }' \
      "$CSV"
  done
  echo
  echo "## Failed Cases"
  echo
  if awk -F, 'NR > 1 && $6 == "FAIL" { found=1; printf "- `%s` expected `%s`, exit `%s`, compiled `%s`, log `%s`\n", $2, $3, $4, $5, $7 } END { exit found ? 0 : 1 }' "$CSV"; then
    :
  else
    echo "No failed cases."
  fi
  echo
  echo "## Files"
  echo
  echo "- CSV: results.csv"
  echo "- Logs: logs/"
} > "$MD"

rm -rf "$TMP_BASE"

echo "REPORT_DIR=$REPORT_DIR"
echo "TOTAL=$TOTAL PASS=$PASS FAIL=$FAIL"
