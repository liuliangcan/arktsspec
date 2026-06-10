# 15.6 调用参数兼容性测试设计

## 测试范围

验证函数、方法、构造器和 lambda 调用参数是否合法：必选参数、可选参数、剩余参数、展开参数、参数赋值兼容，以及智能类型对实参的影响。

## 正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_06_001_PASS_exact_arguments | 参数个数和类型完全匹配。 | compile-pass |
| SEM_15_06_002_PASS_optional_omitted | 可选参数省略。 | compile-pass |
| SEM_15_06_003_PASS_rest_arguments | 剩余参数接收多个实参。 | compile-pass |
| SEM_15_06_004_PASS_spread_tuple | 元组展开后匹配形参。 | compile-pass |
| SEM_15_06_005_PASS_spread_array_literal | 数组字面量展开并线性化。 | compile-pass |
| SEM_15_06_006_PASS_function_scope_smart_arg | 局部变量经 `instanceof` 缩窄后传给子类型参数。 | compile-pass |
| SEM_15_06_007_PASS_local_copy_smart_arg | 全局变量复制到局部后缩窄再传参。 | compile-pass |

## 反向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_06_008_FAIL_missing_required | 缺少必选参数。 | compile-fail |
| SEM_15_06_009_FAIL_excess_argument | 传入多余参数。 | compile-fail |
| SEM_15_06_010_FAIL_arg_not_assignable | 实参不可赋给形参类型。 | compile-fail |
| SEM_15_06_011_FAIL_spread_element_mismatch | 展开元素类型不匹配。 | compile-fail |
| SEM_15_06_012_FAIL_rest_type_mismatch | 剩余参数元素类型不匹配。 | compile-fail |
| SEM_15_06_013_FAIL_branch_outside_no_smart_arg | 在缩窄分支外按子类型传参。 | compile-fail |
| SEM_15_06_014_FAIL_global_scope_narrowed_arg | 假设全局变量缩窄稳定后传参。 | compile-fail |
| SEM_15_06_015_FAIL_reassigned_before_call | 缩窄后重新赋值再传参。 | compile-fail |

## 运行时用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_06_016_RT_rest_argument_values | 剩余参数保持顺序和值。 | runtime |
| SEM_15_06_017_RT_spread_tuple_values | 元组展开后运行值正确。 | runtime |
| SEM_15_06_018_RT_smart_arg_branch | 缩窄分支实际调用目标函数。 | runtime |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 必选/可选参数 | Java 没有可选参数。 | Swift 有默认值和参数标签，匹配规则不同。 | `SEM_15_06_019_PASS_optional_omitted` | `SEM_15_06_020_FAIL_missing_required` |
| 剩余/展开参数 | Java varargs 类似，但无元组展开。 | Swift variadic 不按 ArkTS tuple/array spread 规则。 | `SEM_15_06_020_PASS_spread_array_literal_linearized` | `SEM_15_06_022_FAIL_spread_element_mismatch` |
| 从左到右检查 | Java 还涉及重载最优匹配。 | Swift 诊断更依赖上下文。 | `SEM_15_06_021_RT_rest_order_preserved` | `SEM_15_06_024_FAIL_earlier_arg_not_assignable` |
| 智能实参 | Java pattern variable 只在流作用域内有效。 | Swift 使用显式 narrowed binding。 | `SEM_15_06_022_PASS_local_smart_arg` | `SEM_15_06_026_FAIL_global_smart_arg_assumed` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_06_023_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_06_024_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_06_025_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




