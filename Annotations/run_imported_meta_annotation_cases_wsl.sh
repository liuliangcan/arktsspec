#!/usr/bin/env bash
set +e

SRC="/mnt/c/Users/Administrator/Desktop/arkts-spec/Annotations/ets_cases/AnnotationUsage/modules"
DST="/home/xhl/arkcompiler/test/imported_meta_annotation_cases"
COMPILER="/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda"
SUMMARY="$DST/imported_meta_annotation_summary.tsv"

rm -rf "$DST"
mkdir -p "$DST/logs"
cp "$SRC/anno_meta_export.ets" "$DST/"
cp "$SRC"/ANNO_IMPORT_PASS_00{8,9}_*.ets "$DST/"
cp "$SRC"/ANNO_IMPORT_PASS_010_*.ets "$DST/"
cp "$SRC"/ANNO_IMPORT_FAIL_00{5,6,7}_*.ets "$DST/"

cd "$DST" || exit 2
printf 'file\texpected\tactual\trc\tmatch\n' > "$SUMMARY"

for file in anno_meta_export.ets ANNO_IMPORT_*.ets; do
  expected="success"
  case "$file" in
    ANNO_IMPORT_FAIL_*) expected="failure" ;;
  esac

  base="${file%.ets}"
  "$COMPILER" "$file" --opt-level=2 --extension=ets \
    >"logs/$base.stdout" 2>"logs/$base.stderr"
  rc=$?
  [ "$rc" -eq 0 ] && actual="success" || actual="failure"
  [ "$expected" = "$actual" ] && match="yes" || match="no"

  printf '%s\t%s\t%s\t%s\t%s\n' \
    "$file" "$expected" "$actual" "$rc" "$match" >> "$SUMMARY"
done

cat "$SUMMARY"
