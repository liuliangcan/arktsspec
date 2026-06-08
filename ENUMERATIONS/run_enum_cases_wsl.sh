#!/usr/bin/env bash
set +e

SRC="/mnt/c/Users/Administrator/Desktop/arkts-spec/ENUMERATIONS/ets_cases/Enumerations"
DST="/home/xhl/arkcompiler/test/enum_ets_cases"
ROOT="/home/xhl/arkcompiler/test"
SUMMARY="$DST/enum_run_summary.tsv"

rm -rf "$DST"
mkdir -p "$DST"
cp -r "$SRC"/* "$DST"/

cd "$ROOT" || exit 2

printf 'group\tfile\texpected\tactual\trc\tmatch\n' > "$SUMMARY"

find "$DST" -type f -name '*.ets' | sort | while read -r f; do
  rel="${f#$DST/}"
  group="${rel%%/*}"
  base="$(basename "$f")"
  expected="success"

  case "$group" in
    compile-fail)
      expected="failure"
      ;;
    compile-warn)
      expected="success"
      ;;
    runtime)
      case "$base" in
        ENUM_RT_012_*|ENUM_RT_014_*)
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
awk -F '\t' 'NR == 1 || $6 == "no" { print }' "$SUMMARY" | sed -n '1,25p'

echo "=== SAMPLE_FAILURE_LOGS ==="
awk -F '\t' 'NR > 1 && $6 == "no" { print $2 }' "$SUMMARY" | head -n 5 | while read -r base; do
  full="$(find "$DST" -type f -name "$base.log" | head -n 1)"
  echo "----- $base -----"
  sed -n '1,80p' "$full"
  echo
done

echo "=== SUMMARY_FILE ==="
echo "$SUMMARY"
