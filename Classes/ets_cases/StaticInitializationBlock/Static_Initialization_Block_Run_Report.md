# Static Initialization Block Run Report

## Environment

- Source path: `Classes/ets_cases/StaticInitializationBlock`
- WSL verification path: `/home/xhl/arkcompiler/test/static_initialization_block_cases`
- Toolchain: `/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- Linker: `/home/xhl/arkcompiler/runtime_core/static_core/out/bin/ark_link`
- Runner: `/home/xhl/arkcompiler/test/run.sh`

## Result Summary

| Group | Total | Passed | Failed | Notes |
|---|---:|---:|---:|---|
| compile-pass | 5 | 5 | 0 | All compile and run successfully |
| runtime | 6 | 6 | 0 | Includes one cross-module ark_link case |
| compile-fail | 7 | 7 | 0 | `@expect-error` messages updated from actual WSL output |
| known-issues | 1 | 1 | 0 | Bare `return` in static block compiles unexpectedly |

## Case Results

| Case | Expected | Actual |
|---|---|---|
| `STATIC_BLOCK_PASS_001_static_field_initialized_by_block.ets` | Compile/run pass | Pass |
| `STATIC_BLOCK_PASS_002_block_between_members.ets` | Compile/run pass | Pass |
| `STATIC_BLOCK_PASS_003_call_static_method_in_block.ets` | Compile/run pass | Pass |
| `STATIC_BLOCK_PASS_004_private_static_access_in_block.ets` | Compile/run pass | Pass |
| `STATIC_BLOCK_PASS_005_each_class_has_one_static_block_in_inheritance.ets` | Compile/run pass | Pass |
| `STATIC_BLOCK_RUN_001_not_inherited_by_subclass.ets` | Compile/run pass | Pass |
| `STATIC_BLOCK_RUN_002_class_qualified_access_only.ets` | Compile/run pass | Pass |
| `STATIC_BLOCK_RUN_003_static_field_initializer_order.ets` | Compile/run pass | Pass, actual initialized `tail` is `AC` while `trace` becomes `AB` |
| `STATIC_BLOCK_RUN_004_base_before_child_initialization_order.ets` | Compile/run pass | Pass |
| `STATIC_BLOCK_RUN_005_trigger_on_first_class_access.ets` | Compile/run pass | Pass |
| `STATIC_BLOCK_LINK_001_export_class_static_block_import_use.ets` | Compile/link/run pass | Pass with `ark_link` |
| `STATIC_BLOCK_FAIL_001_multiple_static_blocks.ets` | Compile fail | Pass, `Syntax error ESY0034: Only one static block is allowed in one namespace or class.` |
| `STATIC_BLOCK_FAIL_002_use_this_in_static_block.ets` | Compile fail | Pass, `Semantic error ESE0202: 'this' cannot be referenced from a static context` |
| `STATIC_BLOCK_FAIL_003_use_instance_field_in_static_block.ets` | Compile fail | Pass, `Semantic error ESE0143: Unresolved reference value` |
| `STATIC_BLOCK_FAIL_004_use_instance_method_in_static_block.ets` | Compile fail | Pass, `Semantic error ESE0143: Unresolved reference value` |
| `STATIC_BLOCK_FAIL_005_return_value_in_static_block.ets` | Compile fail | Pass, `Syntax error ESY0287: Unexpected return value.` |
| `STATIC_BLOCK_FAIL_006_super_in_static_block.ets` | Compile fail | Pass, `Semantic error ESE0202: 'super' cannot be referenced from a static context` |
| `STATIC_BLOCK_FAIL_007_reassign_readonly_static_after_block.ets` | Compile fail | Pass, `Semantic error ESE4002: Cannot assign to a readonly field value` |
| `STATIC_BLOCK_KNOWN_ISSUE_001_bare_return_in_static_block_compiles.ets` | Compile fail by spec interpretation | Current compiler passes |

## Cross-Module Verification

```bash
es2panda modules/static_block_link_export.ets --opt-level=2 --extension=ets
es2panda runtime/STATIC_BLOCK_LINK_001_export_class_static_block_import_use.ets --opt-level=2 --extension=ets
ark_link --output linked_static_block.abc -- static_block_link_export.abc STATIC_BLOCK_LINK_001_export_class_static_block_import_use.abc
ark --boot-panda-files=etsstdlib.abc --load-runtimes=ets linked_static_block.abc STATIC_BLOCK_LINK_001_export_class_static_block_import_use.ETSGLOBAL::main
```

Result: compile/link/run pass.

## Findings

- No issue was found for static field initialization, private static access, inheritance non-inheritance, first access trigger, base-before-child order, or cross-module link behavior.
- One implementation issue is recorded: a bare `return` inside a static initialization block compiles successfully. See `known-issues/STATIC_BLOCK_KNOWN_ISSUE_001_bare_return_in_static_block_compiles_report.md`.

## Conclusion

The expanded regression set mostly matches the ArkTS static specification. The only discovered issue is the bare `return` acceptance in a static initialization block.
