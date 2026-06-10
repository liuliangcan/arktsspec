# 15.1 语义基础测试设计

## 测试范围

验证 ArkTS 基础上下文规则：

- 独立表达式的类型。
- 类赋值上下文。
- 变量初始化上下文。
- 数值运算符上下文。
- 字符串运算符上下文。
- 类型参数上下文。

## 正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_01_001_PASS_standalone_int_literal | `let x = 1` 使用整数字面量默认类型。 | compile-pass |
| SEM_15_01_002_PASS_target_double_literal | `let x: double = 1` 由目标类型引导字面量类型。 | compile-pass |
| SEM_15_01_003_PASS_array_literal_target_double | `let a: double[] = [1, 2]` 数组元素使用目标类型。 | compile-pass |
| SEM_15_01_004_PASS_function_arg_target_type | `foo(x: double); foo(1)` 调用实参使用类赋值上下文。 | compile-pass |
| SEM_15_01_005_PASS_string_plus_int | `"x" + 1` 触发字符串转换。 | compile-pass |
| SEM_15_01_006_PASS_string_plus_boolean | `"x" + true` 触发字符串转换。 | compile-pass |
| SEM_15_01_007_PASS_byte_increment | `byte` 前置/后置自增不把变量拓宽成 `int`。 | compile-pass |
| SEM_15_01_008_PASS_short_compound_assignment | `short` 复合赋值保持赋值语义。 | compile-pass |
| SEM_15_01_009_PASS_explicit_generic_number | `foo<number>(1)` 显式指定泛型实参后通过。 | compile-pass |

## 反向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_01_010_FAIL_standalone_object_literal | 对象字面量作为独立表达式，无法推断类型。 | compile-fail |
| SEM_15_01_011_FAIL_incompatible_assignment_like_rhs | 右值类型已知但不可赋给目标类型。 | compile-fail |
| SEM_15_01_012_FAIL_generic_target_no_extra_inference | `foo<T extends number>(x: T); foo(1)` 推断为 `int`，不是 `number`。 | compile-fail |
| SEM_15_01_013_FAIL_string_minus_int | `string - int` 不属于字符串上下文。 | compile-fail |
| SEM_15_01_014_FAIL_boolean_numeric_operator | `true + 1` 在非字符串上下文中非法。 | compile-fail |
| SEM_15_01_015_FAIL_implicit_numeric_narrowing | 隐式数值窄化赋值，例如 `int` 到 `byte`。 | compile-fail |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 独立表达式 | Java 没有 ArkTS 对象字面量；数值字面量规则不同。 | Swift 有字面量推断，但对象字面量模型不同。 | `SEM_15_01_016_PASS_standalone_numeric_array` | `SEM_15_01_017_FAIL_standalone_object_literal` |
| 类赋值上下文 | Java 方法调用转换类似，但没有 union/nullish 目标上下文。 | Swift 通常不做不同数值类型的隐式转换。 | `SEM_15_01_017_PASS_call_arg_target_double` | `SEM_15_01_019_FAIL_rhs_known_not_assignable` |
| 数值运算符 | Java 小整数提升类似，但 ArkTS `number` 与整数除法要单独测。 | Swift 不允许隐式混合数值类型。 | `SEM_15_01_018_PASS_int_division_result` | `SEM_15_01_021_FAIL_boolean_numeric_operator` |
| 字符串 `+` | Java 也支持字符串拼接。 | Swift 需要插值或显式转换。 | `SEM_15_01_019_PASS_string_plus_nullish` | `SEM_15_01_023_FAIL_string_minus_int` |
| 类型参数目标 | Java 泛型推断可受约束/目标影响。 | Swift 泛型推断与数字字面量行为不同。 | `SEM_15_01_020_PASS_explicit_T_number` | `SEM_15_01_025_FAIL_implicit_int_for_T_extends_number` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_01_021_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_01_022_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_01_023_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




