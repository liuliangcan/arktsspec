# 15.12 类型擦除测试设计

## 测试范围

验证 `Any`、`never`、nullish、泛型、类型参数、联合、数组、定长数组、函数类型、元组、字符串字面量和工具类型相关的有效类型映射。

## 正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_12_001_PASS_string_literal_effective_string | 字符串字面量有效类型为 `string`。 | compile-pass |
| SEM_15_12_002_PASS_type_parameter_constraint | 类型参数有效类型为其约束。 | compile-pass |
| SEM_15_12_003_PASS_union_effective | 联合类型有效类型由成员有效类型组成。 | compile-pass |
| SEM_15_12_004_PASS_array_effective_array | `T[]` 映射为 `Array<T>`。 | compile-pass |
| SEM_15_12_005_PASS_fixed_array_preserved | 定长数组有效类型保持定长数组语义。 | compile-pass |
| SEM_15_12_006_PASS_nonnullish_effective | `NonNullish<T>` 移除 nullish。 | compile-pass |

## 反向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_12_007_FAIL_erased_signature_conflict | 擦除后签名冲突。 | compile-fail |
| SEM_15_12_008_FAIL_default_any_object_member | 无约束类型参数默认 `Any`，不能假设有 `Object` 成员。 | compile-fail |
| SEM_15_12_009_FAIL_tuple_effective_mismatch | 元组有效类型不匹配。 | compile-fail |
| SEM_15_12_010_FAIL_function_effective_mismatch | 函数有效类型不匹配。 | compile-fail |
| SEM_15_12_011_FAIL_never_wrong_context | `never` 在错误上下文中使用。 | compile-fail |

## 运行时用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_12_012_RT_generic_cast_erased | 泛型 cast 按有效/擦除类型检查。 | runtime |
| SEM_15_12_013_RT_erased_generic_field_read | 读取泛型字段暴露擦除风险。 | runtime |
| SEM_15_12_014_RT_literal_runtime_string | 字面量运行时按字符串行为。 | runtime |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 有效类型映射 | Java 擦除主要覆盖泛型。 | Swift 没有 ArkTS union/nullish 有效类型映射。 | `SEM_15_12_015_PASS_literal_effective_string` | `SEM_15_12_016_FAIL_unconstrained_T_assume_Object` |
| 擦除签名冲突 | Java 泛型擦除冲突类似，但范围更窄。 | Swift 通常保留更多泛型区分。 | `SEM_15_12_016_PASS_non_conflicting_effective_signatures` | `SEM_15_12_018_FAIL_Array_string_vs_Array_number_conflict` |
| 运行时擦除检查 | Java 参数化类型 cast 常有 unchecked 行为。 | Swift cast 可能保留更多泛型信息。 | `SEM_15_12_017_RT_generic_cast_effective_class` | `SEM_15_12_020_RT_class_cast_error_path` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_12_018_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_12_019_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_12_020_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |





## 归档吸纳补充用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_12_021_FAIL_ARCHIVE_overload_equivalent_return_ignored | 归档吸纳：overload equivalent return ignored。来源 `Overloading\compile-fail\OVERLOAD_FAIL_002_overload_equivalent_return_ignored.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_12_022_FAIL_ARCHIVE_function_type_parameters_erased_equivalent | 归档吸纳：function type parameters erased equivalent。来源 `Overloading\compile-fail\OVERLOAD_FAIL_019_function_type_parameters_erased_equivalent.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_12_023_FAIL_ARCHIVE_tuple_same_arity_erased_equivalent | 归档吸纳：tuple same arity erased equivalent。来源 `Overloading\compile-fail\OVERLOAD_FAIL_020_tuple_same_arity_erased_equivalent.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_12_024_FAIL_ARCHIVE_method_array_type_args_erased_equivalent | 归档吸纳：method array type args erased equivalent。来源 `Overloading\compile-fail\OVERLOAD_FAIL_021_method_array_type_args_erased_equivalent.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_12_025_FAIL_ARCHIVE_static_method_array_type_args_erased_equivalent | 归档吸纳：static method array type args erased equivalent。来源 `Overloading\compile-fail\OVERLOAD_FAIL_022_static_method_array_type_args_erased_equivalent.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_12_026_FAIL_ARCHIVE_constructor_array_type_args_erased_equivalent | 归档吸纳：constructor array type args erased equivalent。来源 `Overloading\compile-fail\OVERLOAD_FAIL_023_constructor_array_type_args_erased_equivalent.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_12_027_FAIL_ARCHIVE_ambient_function_array_type_args_erased_equivalent | 归档吸纳：ambient function array type args erased equivalent。来源 `Overloading\compile-fail\OVERLOAD_FAIL_024_ambient_function_array_type_args_erased_equivalent.d.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_12_028_PASS_ARCHIVE_different_arity_not_equivalent | 归档吸纳：different arity not equivalent。来源 `Overloading\compile-pass\OVERLOAD_PASS_013_different_arity_not_equivalent.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_12_029_PASS_ARCHIVE_explicit_equivalent_signatures_allowed | 归档吸纳：explicit equivalent signatures allowed。来源 `Overloading\compile-pass\OVERLOAD_PASS_014_explicit_equivalent_signatures_allowed.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_12_030_PASS_ARCHIVE_generic_plain_equivalent_textual_order | 归档吸纳：generic plain equivalent textual order。来源 `Overloading\compile-pass\OVERLOAD_PASS_015_generic_plain_equivalent_textual_order.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_12_031_PASS_ARCHIVE_generic_class_method_equivalent_textual_order | 归档吸纳：generic class method equivalent textual order。来源 `Overloading\compile-pass\OVERLOAD_PASS_016_generic_class_method_equivalent_textual_order.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
