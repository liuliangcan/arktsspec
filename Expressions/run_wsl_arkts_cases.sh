#!/usr/bin/env bash
set -euo pipefail

SRC=/mnt/c/Users/Administrator/Desktop/arkts-spec/Expressions/ets_cases/GeneralExpressions
DST=/home/ubuntu/arkcompiler/lsl9/ets_cases
RUN_SH=/home/ubuntu/arkcompiler/test/run.sh
RESULT_ROOT=/home/ubuntu/arkcompiler/lsl9/test_results
STAMP=$(date +"%Y%m%d_%H%M%S")
RESULT_DIR="$RESULT_ROOT/$STAMP"
LOG_DIR="$RESULT_DIR/logs"
BUILD_DIR="$RESULT_DIR/build"
REPORT="$RESULT_DIR/test_report.md"

sync_cases() {
  test -d "$SRC"
  mkdir -p "$DST"
  if command -v rsync >/dev/null 2>&1; then
    rsync -a --delete "$SRC/" "$DST/"
  else
    find "$DST" -mindepth 1 -maxdepth 1 -exec rm -rf {} +
    cp -a "$SRC/." "$DST/"
  fi
}

init_report() {
  mkdir -p "$LOG_DIR" "$BUILD_DIR"
  {
    echo "# ArkTS lsl9 ETS Test Report"
    echo
    echo "- Date: $(date -Iseconds)"
    echo "- Runner: $RUN_SH"
    echo "- Cases: $DST"
    echo "- Logs: $LOG_DIR"
    echo
    echo "## Summary"
    echo
    echo "| Group | Expected | Total | Passed | Failed |"
    echo "|---|---:|---:|---:|---:|"
  } > "$REPORT"
}

run_one() {
  local group=$1
  local file=$2
  local base
  base=$(basename "$file" .ets)
  local log="$LOG_DIR/${group}_${base}.log"
  local work="$BUILD_DIR/$group"
  mkdir -p "$work"
  rm -f "$work/$base.abc" "$work/$base.txt"

  set +e
  (
    cd "$work"
    "$RUN_SH" "$file"
  ) > "$log" 2>&1
  local status=$?
  set -e

  local result=FAIL
  local reason=""
  if [[ "$group" == "compile-fail" ]]; then
    if [[ $status -ne 0 && ! -f "$work/$base.abc" ]]; then
      result=PASS
      reason="compile failed as expected"
    elif [[ $status -ne 0 ]]; then
      reason="compiled but run/disasm failed"
    else
      reason="unexpected success"
    fi
  else
    if [[ $status -eq 0 ]]; then
      result=PASS
      reason="compiled and executed"
    else
      reason="run.sh exit $status"
    fi
  fi

  printf '%s\t%s\t%s\t%s\t%s\n' "$group" "$base" "$result" "$status" "$reason" >> "$RESULT_DIR/results.tsv"
}

run_group() {
  local group=$1
  find "$DST/$group" -maxdepth 1 -name "*.ets" -print0 | sort -z | while IFS= read -r -d '' file; do
    run_one "$group" "$file"
  done
}

append_group_summary() {
  local group=$1
  local expected=$2
  local total passed failed
  total=$(awk -F '\t' -v g="$group" '$1==g {c++} END {print c+0}' "$RESULT_DIR/results.tsv")
  passed=$(awk -F '\t' -v g="$group" '$1==g && $3=="PASS" {c++} END {print c+0}' "$RESULT_DIR/results.tsv")
  failed=$((total - passed))
  echo "| $group | $expected | $total | $passed | $failed |" >> "$REPORT"
}

append_failures() {
  {
    echo
    echo "## Failures"
    echo
  } >> "$REPORT"
  if awk -F '\t' '$3!="PASS" {found=1} END {exit found ? 0 : 1}' "$RESULT_DIR/results.tsv"; then
    {
      echo "| Group | Case | Exit | Reason | Log |"
      echo "|---|---|---:|---|---|"
    } >> "$REPORT"
    awk -F '\t' -v logdir="$LOG_DIR" '$3!="PASS" {
      logfile=logdir "/" $1 "_" $2 ".log"
      printf("| %s | %s | %s | %s | %s |\n", $1, $2, $4, $5, logfile)
    }' "$RESULT_DIR/results.tsv" >> "$REPORT"
  else
    echo "No failures." >> "$REPORT"
  fi
}

append_details() {
  {
    echo
    echo "## Details"
    echo
    echo "| Group | Case | Result | Exit | Reason |"
    echo "|---|---|---|---:|---|"
  } >> "$REPORT"
  awk -F '\t' '{printf("| %s | %s | %s | %s | %s |\n", $1, $2, $3, $4, $5)}' "$RESULT_DIR/results.tsv" >> "$REPORT"
}

sync_cases
init_report
: > "$RESULT_DIR/results.tsv"
run_group compile-pass
run_group runtime
run_group compile-fail
append_group_summary compile-pass "compile+run success"
append_group_summary runtime "compile+run success"
append_group_summary compile-fail "compile failure"
append_failures
append_details

echo "$REPORT"
