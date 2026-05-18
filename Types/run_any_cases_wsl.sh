#!/usr/bin/env bash
set +e

SRC="/mnt/c/Users/Administrator/Desktop/arkts-spec/Types/ets_cases/Any"
DST="/home/xhl/arkcompiler/test/any_ets_cases"
ROOT="/home/xhl/arkcompiler/test"
SUMMARY="$DST/any_run_summary.tsv"

rm -rf "$DST"
mkdir -p "$DST"
cp -r "$SRC"/* "$DST"/

cd "$ROOT" || exit 2

printf 'group\tfile\texpected\tactual\trc\tmatch\n' > "$SUMMARY"

find "$DST/compile-pass" "$DST/compile-fail" "$DST/runtime" -type f -name '*.ets' | sort | while read -r f; do
  rel="${f#$DST/}"
  group="${rel%%/*}"
  base="$(basename "$f")"
  expected="success"

  case "$group" in
    compile-fail)
      expected="failure"
      ;;
    runtime)
      case "$base" in
        ANY_RT_044_*|ANY_RT_045_*)
          expected="failure"
          ;;
        *)
          expected="success"
          ;;
      esac
      ;;
    compile-pass)
      expected="success"
      ;;
  esac

  ./run.sh "$f" > "$f.log" 2>&1
  rc=$?

  if [ "$rc" -eq 0 ]; then
    actual="success"
  else
    actual="failure"
  fi

  if [ "$expected" = "$actual" ]; then
    match="yes"
  else
    match="no"
  fi

  printf '%s\t%s\t%s\t%s\t%s\t%s\n' \
    "$group" "$base" "$expected" "$actual" "$rc" "$match" >> "$SUMMARY"
done

awk -F '\t' '
  NR > 1 {
    total++
    grp[$1]++
    if ($6 == "yes") ok++
    if ($6 == "no") bad++
    if ($6 == "yes") gok[$1]++
    if ($6 == "no") gbad[$1]++
  }
  END {
    print "=== SUMMARY ==="
    print "TOTAL=" total
    print "MATCH=" ok
    print "MISMATCH=" bad
    for (g in grp) {
      print "GROUP " g ": total=" grp[g] ", match=" (gok[g] + 0) ", mismatch=" (gbad[g] + 0)
    }
  }
' "$SUMMARY"

echo "=== FIRST_MISMATCHES ==="
awk -F '\t' 'NR == 1 || $6 == "no" { print }' "$SUMMARY" | sed -n '1,40p'

echo "=== SAMPLE_FAILURE_LOGS ==="
awk -F '\t' 'NR > 1 && $6 == "no" { print $2 }' "$SUMMARY" | head -n 8 | while read -r base; do
  full="$(find "$DST" -type f -name "$base.log" | head -n 1)"
  echo "----- $base -----"
  sed -n '1,120p' "$full"
  echo
done

echo "=== SUMMARY_FILE ==="
echo "$SUMMARY"
