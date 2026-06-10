# ArkTS Chapter 15 Semantic Rules Test Report

- Run time: 20260610_120914
- Runner: /home/ubuntu/arkcompiler/test/run.sh
- Total cases: 421
- Expected outcomes: 406
- Mismatches: 15

## Counts by Outcome

| Outcome | Count |
|---|---:|
| EXPECTED | 406 |
| UNEXPECTED_FAIL | 9 |
| UNEXPECTED_PASS | 6 |

## Counts by Section

| Section | Total | Mismatches |
|---|---:|---:|
| `15_01_semantic_essentials` | 23 | 0 |
| `15_02_subtyping` | 42 | 0 |
| `15_03_type_identity` | 16 | 0 |
| `15_04_assignability` | 22 | 0 |
| `15_05_variance` | 16 | 0 |
| `15_06_call_arguments` | 25 | 0 |
| `15_07_type_inference` | 25 | 0 |
| `15_08_smart_casts` | 39 | 5 |
| `15_09_overriding` | 22 | 0 |
| `15_10_overloading` | 44 | 0 |
| `15_11_overload_resolution` | 73 | 10 |
| `15_12_type_erasure` | 31 | 0 |
| `15_13_static_initialization` | 19 | 0 |
| `15_14_compatibility_features` | 24 | 0 |

## Mismatches

| ID | Section | Expect | Exit | Outcome | Log |
|---|---|---|---:|---|---|
| `SEM_15_08_028_FAIL_function_declared_base_init_derived_member` | `15_08_smart_casts` | `compile-fail` | 0 | UNEXPECTED_PASS | `test_reports/20260610_120914/logs/15_08_smart_casts__compile-fail__SEM_15_08_028_FAIL_function_declared_base_init_derived_member.log` |
| `SEM_15_08_029_FAIL_function_declared_base_init_derived_assign` | `15_08_smart_casts` | `compile-fail` | 0 | UNEXPECTED_PASS | `test_reports/20260610_120914/logs/15_08_smart_casts__compile-fail__SEM_15_08_029_FAIL_function_declared_base_init_derived_assign.log` |
| `SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member` | `15_08_smart_casts` | `compile-fail` | 0 | UNEXPECTED_PASS | `test_reports/20260610_120914/logs/15_08_smart_casts__compile-fail__SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member.log` |
| `SEM_15_08_035_FAIL_function_declared_base_after_call_member` | `15_08_smart_casts` | `compile-fail` | 0 | UNEXPECTED_PASS | `test_reports/20260610_120914/logs/15_08_smart_casts__compile-fail__SEM_15_08_035_FAIL_function_declared_base_after_call_member.log` |
| `SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow` | `15_08_smart_casts` | `compile-fail` | 0 | UNEXPECTED_PASS | `test_reports/20260610_120914/logs/15_08_smart_casts__compile-fail__SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow.log` |
| `SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload` | `15_11_overload_resolution` | `compile-fail` | 0 | UNEXPECTED_PASS | `test_reports/20260610_120914/logs/15_11_overload_resolution__compile-fail__SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload.log` |
| `SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic` | `15_11_overload_resolution` | `compile-pass` | 1 | UNEXPECTED_FAIL | `test_reports/20260610_120914/logs/15_11_overload_resolution__compile-pass__SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.log` |
| `SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload` | `15_11_overload_resolution` | `compile-pass` | 1 | UNEXPECTED_FAIL | `test_reports/20260610_120914/logs/15_11_overload_resolution__compile-pass__SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.log` |
| `SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body` | `15_11_overload_resolution` | `compile-pass` | 1 | UNEXPECTED_FAIL | `test_reports/20260610_120914/logs/15_11_overload_resolution__compile-pass__SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.log` |
| `SEM_15_11_025_RT_receiver_declared_base_function_scope` | `15_11_overload_resolution` | `runtime` | 1 | UNEXPECTED_FAIL | `test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_025_RT_receiver_declared_base_function_scope.log` |
| `SEM_15_11_027_RT_receiver_declared_base_direct_new_function` | `15_11_overload_resolution` | `runtime` | 1 | UNEXPECTED_FAIL | `test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_027_RT_receiver_declared_base_direct_new_function.log` |
| `SEM_15_11_029_RT_receiver_declared_base_from_return_function` | `15_11_overload_resolution` | `runtime` | 1 | UNEXPECTED_FAIL | `test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_029_RT_receiver_declared_base_from_return_function.log` |
| `SEM_15_11_031_RT_receiver_declared_base_local_copy_global` | `15_11_overload_resolution` | `runtime` | 1 | UNEXPECTED_FAIL | `test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_031_RT_receiver_declared_base_local_copy_global.log` |
| `SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call` | `15_11_overload_resolution` | `runtime` | 1 | UNEXPECTED_FAIL | `test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.log` |
| `SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function` | `15_11_overload_resolution` | `runtime` | 1 | UNEXPECTED_FAIL | `test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.log` |
