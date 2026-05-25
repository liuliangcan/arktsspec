# ArkTS重载用例验证报告

## 验证环境

- WSL目录：`/home/xhl/arkcompiler/test/overloading_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 编译参数：`--opt-level=2 --extension=ets`

## 正向用例

`compile-pass` 目录下 13 个 `.ets/.d.ets` 文件均编译通过。

## 负向用例结果

以下负向用例已按 WSL 实际错误信息回填 `@expect-error`：

- `OVERLOAD_FAIL_001_no_matching_function.ets`：`ESE0127 No matching call signature for overloadFail001Value(Boolean)`
- `OVERLOAD_FAIL_002_overload_equivalent_return_ignored.ets`：`ESE0131 Function overloadFail002Value with this assembly signature already declared.`
- `OVERLOAD_FAIL_003_return_type_not_used_for_resolution.ets`：`ESE0318 Type 'String' cannot be assigned to type 'Int'`
- `OVERLOAD_FAIL_004_explicit_overload_missing_identifier.ets`：`ESE0143 Unresolved reference overloadFail004Missing`
- `OVERLOAD_FAIL_005_explicit_overload_non_function.ets`：`ESE0384 overloaded name must refer to an accessible method.`
- `OVERLOAD_FAIL_006_explicit_overload_implicit_name.ets`：`ESE0389 The overloaded name 'overloadFail006Value' can't refer to a function with overload signatures.`
- `OVERLOAD_FAIL_007_overload_name_same_as_function_not_listed.ets`：`ESE0397 Method with the same name as overload declaration 'overloadFail007Call', overloadlist must list this medhod.`
- `OVERLOAD_FAIL_008_export_overload_contains_unexported.ets`：`ESE0456 The overload function must be exported along because the overload alias is exported.`
- `OVERLOAD_FAIL_009_public_overload_contains_protected.ets`：`ESE0386 Access modifier mismatch`
- `OVERLOAD_FAIL_010_static_overload_non_static_method.ets`：`ESE0387 Overload alias and overloaded method name must have exactly the same modifiers (static, async).`
- `OVERLOAD_FAIL_011_non_static_overload_static_method.ets`：`ESE0387 Overload alias and overloaded method name must have exactly the same modifiers (static, async).`
- `OVERLOAD_FAIL_012_class_overload_missing_method.ets`：`ESE0384 overloaded name must refer to an accessible method.`
- `OVERLOAD_FAIL_013_class_overload_implicit_method_name.ets`：`ESE0389 The overloaded name 'read' can't refer to a function with overload signatures.`
- `OVERLOAD_FAIL_014_class_overload_same_name_method_not_listed.ets`：`ESE0397 Method with the same name as overload declaration 'read', overloadlist must list this medhod.`
- `OVERLOAD_FAIL_015_constructor_no_matching.ets`：`ESE0127 No matching construct signature`
- `OVERLOAD_FAIL_016_ambient_missing_overload_target.d.ets`：`ESE0143 Unresolved reference overloadFail016Missing`
- `OVERLOAD_FAIL_017_union_common_member_overloaded.ets`：`ESE0391 Overload declaration cannot be called by union.`
- `OVERLOAD_FAIL_018_receiver_overload_method_call.ets`：`ESE0087 Property 'overloadFail018Call' does not exist on type 'OverloadFail018Receiver'`

## 结论

本轮新增重载专项中，正向用例全部编译通过，负向用例全部按规范预期编译失败，未发现需要标记 `KNOWN_ISSUE` 的场景。
