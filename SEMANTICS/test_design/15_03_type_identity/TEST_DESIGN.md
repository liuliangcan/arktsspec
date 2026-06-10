# 15.3 类型同一性测试设计

## 测试范围

验证两个类型是否“同一”。重点覆盖基础类型、类类型、元组、函数签名、泛型实参，以及由相互子类型关系或有效类型产生的同一性。

## 正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_03_001_PASS_same_primitive | 相同基础类型，例如 `int` 与 `int`。 | compile-pass |
| SEM_15_03_002_PASS_same_class | 同一个类类型。 | compile-pass |
| SEM_15_03_003_PASS_same_tuple | 元组长度和元素类型都相同。 | compile-pass |
| SEM_15_03_004_PASS_mutual_subtyping_identity | 通过相互子类型关系判定同一。 | compile-pass |
| SEM_15_03_005_PASS_same_function_signature | 函数有效签名一致。 | compile-pass |

## 反向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_03_006_FAIL_tuple_length_differs | 元组长度不同。 | compile-fail |
| SEM_15_03_007_FAIL_tuple_element_differs | 元组元素类型不同。 | compile-fail |
| SEM_15_03_008_FAIL_generic_arg_differs | 泛型类型实参不同。 | compile-fail |
| SEM_15_03_009_FAIL_array_base_vs_derived | `Array<Base>` 与 `Array<Derived>` 不应当作同一类型。 | compile-fail |
| SEM_15_03_010_FAIL_return_type_only_overload_identity | 只靠返回类型不同来区分重载。 | compile-fail |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 命名类型和基础类型同一 | Java 区分 primitive、reference 和赋值转换。 | Swift 名义类型和 protocol conform 不等同。 | `SEM_15_03_011_PASS_same_named_class` | `SEM_15_03_012_FAIL_same_shape_unrelated_classes` |
| 复合类型同一 | Java 泛型擦除可能导致签名冲突。 | Swift 通常保留泛型区分，元组标签也可能影响类型。 | `SEM_15_03_012_PASS_same_tuple_and_function` | `SEM_15_03_014_FAIL_generic_argument_differs` |
| 有效类型同一 | Java 擦除主要影响泛型。 | Swift 没有 ArkTS 这种 union/nullish 有效类型映射。 | `SEM_15_03_013_PASS_effective_literal_string` | `SEM_15_03_016_FAIL_return_type_only_identity` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_03_014_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_03_015_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_03_016_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




