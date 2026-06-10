# 15.14 兼容性特性测试设计

## 测试范围

验证扩展条件表达式、truthiness、以及 `&&` / `||` 的值和类型行为。这些是兼容性特性，应与核心静态语义测试分组统计。

## 运行时 truthiness 用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_14_001_RT_empty_string_false | 空字符串为 false。 | runtime |
| SEM_15_14_002_RT_nonempty_string_true | 非空字符串为 true。 | runtime |
| SEM_15_14_003_RT_zero_int_false | 整数 `0` 为 false。 | runtime |
| SEM_15_14_004_RT_nonzero_int_true | 非零整数为 true。 | runtime |
| SEM_15_14_005_RT_nan_false | `NaN` 为 false。 | runtime |
| SEM_15_14_006_RT_null_false | `null` 为 false。 | runtime |
| SEM_15_14_007_RT_undefined_false | `undefined` 为 false。 | runtime |
| SEM_15_14_008_RT_object_true | 非 nullish 对象为 true。 | runtime |
| SEM_15_14_009_RT_false_or_int | `false || 1` 的值和类型行为。 | runtime |
| SEM_15_14_010_RT_true_or_int | `true || 1` 的值和类型行为。 | runtime |
| SEM_15_14_011_RT_zero_and_string | `0 && "x"` 的值和类型行为。 | runtime |
| SEM_15_14_012_RT_one_and_string | `1 && "x"` 的值和类型行为。 | runtime |

## 编译用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_14_013_PASS_function_truthiness_nullish | 函数局部 truthiness 缩窄 nullish。 | compile-pass |
| SEM_15_14_014_PASS_local_copy_truthiness | 全局变量复制到局部后做 truthiness 判断。 | compile-pass |
| SEM_15_14_015_FAIL_logical_result_wrong_assignment | `&&` 或 `||` 结果赋给不兼容类型。 | compile-fail |
| SEM_15_14_016_FAIL_union_truthiness_wrong_assumption | union truthiness 分支错误移除成员。 | compile-fail |
| SEM_15_14_017_FAIL_global_truthiness_narrowing | 假设全局变量 truthiness 缩窄稳定。 | compile-fail |
| SEM_15_14_018_FAIL_falsy_literal_wrong_branch_type | falsy 字面量分支类型判断错误。 | compile-fail |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 扩展条件表达式 | Java 条件必须是 `boolean`。 | Swift 条件必须是 `Bool`。 | `SEM_15_14_019_RT_empty_string_false` | `SEM_15_14_020_FAIL_truthiness_wrong_branch_type` |
| nullish truthiness | Java 的 `null` 不能直接作为条件。 | Swift Optional 不能直接作为 `Bool`。 | `SEM_15_14_020_RT_null_false` | `SEM_15_14_022_FAIL_global_truthiness_narrow_assumed` |
| `&&` / `||` 值结果 | Java 结果总是 boolean。 | Swift 结果总是 `Bool`。 | `SEM_15_14_021_RT_false_or_int` | `SEM_15_14_024_FAIL_assume_boolean_result_only` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_14_022_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_14_023_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_14_024_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




