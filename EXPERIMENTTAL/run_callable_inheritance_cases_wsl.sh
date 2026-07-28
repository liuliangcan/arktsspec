#!/usr/bin/env bash
set +e

SRC="/mnt/c/Users/Administrator/Desktop/arkts-spec/EXPERIMENTTAL/ets_cases/CallableInheritance"
DST="/home/xhl/arkcompiler/test/callable_inheritance_ets_cases"
ROOT="/home/xhl/arkcompiler/test"
SUMMARY="$DST/callable_inheritance_run_summary.tsv"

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
  [ "$group" = "compile-fail" ] && expected="failure"

  ./run.sh "$f" > "$f.log" 2>&1
  rc=$?
  [ "$rc" -eq 0 ] && actual="success" || actual="failure"
  [ "$expected" = "$actual" ] && match="yes" || match="no"

  printf '%s\t%s\t%s\t%s\t%s\t%s\n' \
    "$group" "$base" "$expected" "$actual" "$rc" "$match" >> "$SUMMARY"
done

cat "$SUMMARY"
