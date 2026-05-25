# ArkTS重载用例验证报告

## 验证环境

- WSL目录：`/home/xhl/arkcompiler/test/overloading_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 编译参数：`--opt-level=2 --extension=ets`

## 正向用例

`compile-pass` 目录下 17 个 `.ets/.d.ets` 文件均编译通过。

本次补充并验证通过的正向用例：

- `OVERLOAD_PASS_013_different_arity_not_equivalent.ets`
- `OVERLOAD_PASS_014_explicit_equivalent_signatures_allowed.ets`
- `OVERLOAD_PASS_015_generic_plain_equivalent_textual_order.ets`
- `OVERLOAD_PASS_016_generic_class_method_equivalent_textual_order.ets`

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
- `OVERLOAD_FAIL_019_function_type_parameters_erased_equivalent.ets`：`ESE0131 Function overloadFail019Value with this assembly signature already declared.`
- `OVERLOAD_FAIL_020_tuple_same_arity_erased_equivalent.ets`：`ESE0131 Function overloadFail020Value with this assembly signature already declared.`
- `OVERLOAD_FAIL_021_method_array_type_args_erased_equivalent.ets`：`ESE0131 Function read with this assembly signature already declared.`
- `OVERLOAD_FAIL_022_static_method_array_type_args_erased_equivalent.ets`：`ESE0131 Function read with this assembly signature already declared.`
- `OVERLOAD_FAIL_023_constructor_array_type_args_erased_equivalent.ets`：`ESE0131 Function constructor with this assembly signature already declared.`

## KNOWN_ISSUE

以下用例按 ArkTS 静态规范应编译失败，但当前 WSL 编译通过，已在用例中以 `KNOWN_ISSUE` 标记：

- `OVERLOAD_FAIL_024_ambient_function_array_type_args_erased_equivalent.d.ets`：规范说明 ambient overload function declaration 与普通显式 overload 语法和语义一致，`Array<string>` 与 `Array<int>` 的 effective signature type 等价时应报重复签名错误；当前编译器只输出 `W0022 Function overloadFail024Value with this assembly signature already declared.`，退出码为 0。

## 结论

本轮新增重载专项中，正向用例全部编译通过；普通函数、函数类型参数、tuple、实例方法、静态方法、构造器的 overload-equivalent 负向用例均按规范失败。ambient function 等价签名当前仅产生 warning 并编译通过，已标记 `KNOWN_ISSUE`。
