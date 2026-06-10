#!/usr/bin/env bash
set -u

ROOT_DIR=${1:-/mnt/d/work/spec/semantics15}
RUN_SH=${2:-/home/ubuntu/arkcompiler/test/run.sh}

cd "$ROOT_DIR" || exit 2

STAMP=$(date +%Y%m%d_%H%M%S)
REPORT_DIR="test_reports/$STAMP"
LOG_DIR="$REPORT_DIR/logs"
WORK_DIR="$REPORT_DIR/work"
mkdir -p "$LOG_DIR" "$WORK_DIR"

CSV="$REPORT_DIR/results.csv"
MD="$REPORT_DIR/report.md"
printf 'id,section,bucket,expect,actual_exit,outcome,duration_sec,source,log\n' > "$CSV"

expected_count=0
mismatch_count=0
idx=0
total=$(find ets_cases/Semantic_Rules -type f -name '*.ets' | wc -l)

while IFS= read -r src; do
  idx=$((idx + 1))
  id=$(basename "$src" .ets)
  section=$(echo "$src" | cut -d/ -f3)
  bucket=$(echo "$src" | cut -d/ -f4)
  expect=$(grep -m1 '@expect' "$src" | sed -E 's/.*@expect[[:space:]]+([^[:space:]]+).*/\1/')
  [ -n "$expect" ] || expect="$bucket"

  safe="${section}__${bucket}__${id}"
  case_work="$WORK_DIR/$safe"
  mkdir -p "$case_work"
  log="$LOG_DIR/$safe.log"
  abs_src="$(pwd)/$src"

  start=$(date +%s)
  (cd "$case_work" && "$RUN_SH" "$abs_src") > "$log" 2>&1
  rc=$?
  end=$(date +%s)
  dur=$((end - start))

  if [ "$expect" = "compile-fail" ]; then
    if [ "$rc" -ne 0 ]; then
      outcome="EXPECTED"
      expected_count=$((expected_count + 1))
    else
      outcome="UNEXPECTED_PASS"
      mismatch_count=$((mismatch_count + 1))
    fi
  else
    if [ "$rc" -eq 0 ]; then
      outcome="EXPECTED"
      expected_count=$((expected_count + 1))
    else
      outcome="UNEXPECTED_FAIL"
      mismatch_count=$((mismatch_count + 1))
    fi
  fi

  esc_src=${src//,/;}
  esc_log=${log//,/;}
  printf '%s,%s,%s,%s,%s,%s,%s,%s,%s\n' \
    "$id" "$section" "$bucket" "$expect" "$rc" "$outcome" "$dur" "$esc_src" "$esc_log" >> "$CSV"

  if [ $((idx % 25)) -eq 0 ]; then
    echo "[$idx/$total] processed"
  fi
done < <(find ets_cases/Semantic_Rules -type f -name '*.ets' | sort)

{
  echo '# ArkTS Chapter 15 Semantic Rules Test Report'
  echo
  echo "- Run time: $STAMP"
  echo "- Runner: $RUN_SH"
  echo "- Total cases: $total"
  echo "- Expected outcomes: $expected_count"
  echo "- Mismatches: $mismatch_count"
  echo
  echo '## Counts by Outcome'
  echo
  echo '| Outcome | Count |'
  echo '|---|---:|'
  awk -F, 'NR>1 {c[$6]++} END {for (k in c) print "| " k " | " c[k] " |"}' "$CSV" | sort
  echo
  echo '## Counts by Section'
  echo
  echo '| Section | Total | Mismatches |'
  echo '|---|---:|---:|'
  awk -F, 'NR>1 {t[$2]++; if ($6 != "EXPECTED") m[$2]++} END {for (k in t) print "| `" k "` | " t[k] " | " (m[k]+0) " |"}' "$CSV" | sort
  echo
  echo '## Mismatches'
  echo
  echo '| ID | Section | Expect | Exit | Outcome | Log |'
  echo '|---|---|---|---:|---|---|'
  awk -F, 'NR>1 && $6 != "EXPECTED" {print "| `" $1 "` | `" $2 "` | `" $4 "` | " $5 " | " $6 " | `" $9 "` |"}' "$CSV"
} > "$MD"

echo "$REPORT_DIR"
