# 15.2 子类型关系测试设计

## 测试范围

验证以下子类型关系：

- 非泛型类和接口。
- 泛型类和接口。
- 字面量类型。
- 元组类型。
- 联合类型。
- 函数类型。
- 定长数组类型。
- 交叉类型和差集类型。

## 类和接口用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_02_001_PASS_CLASS_extends_class | `Derived extends Base`，`Derived` 可赋给 `Base`。 | compile-pass |
| SEM_15_02_002_PASS_CLASS_class_to_object | 未显式继承的类也是 `Object` 子类型。 | compile-pass |
| SEM_15_02_003_PASS_CLASS_implements_interface | 类声明 `implements I` 后实例可赋给接口。 | compile-pass |
| SEM_15_02_004_PASS_CLASS_interface_extends | 子接口可赋给父接口。 | compile-pass |
| SEM_15_02_005_FAIL_CLASS_base_to_derived | `Base` 赋给 `Derived`。 | compile-fail |
| SEM_15_02_006_FAIL_CLASS_unrelated_classes | 无关类之间赋值。 | compile-fail |
| SEM_15_02_007_FAIL_CLASS_not_implemented_interface | 只“长得像”接口但没有 `implements`。 | compile-fail |
| SEM_15_02_008_FAIL_CLASS_sibling_interfaces | 兄弟接口之间赋值。 | compile-fail |

## 泛型用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_02_009_PASS_GEN_exact_generic_super | `C<T> extends B<T>` 精确类型实参赋值。 | compile-pass |
| SEM_15_02_010_PASS_GEN_generic_interface_extends | 泛型子接口赋给泛型父接口。 | compile-pass |
| SEM_15_02_011_PASS_GEN_variance_compatible | 符合声明处 variance 的赋值。 | compile-pass |
| SEM_15_02_012_FAIL_GEN_invariant_mismatch | 默认不变泛型中 `Box<Derived>` 赋给 `Box<Base>`。 | compile-fail |
| SEM_15_02_013_FAIL_GEN_wrong_arg_count | 泛型类型实参数量错误。 | compile-fail |
| SEM_15_02_014_FAIL_GEN_variance_wrong_direction | variance 方向错误。 | compile-fail |

## 字面量、元组、联合、函数类型用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_02_015_PASS_LIT_string_literal_to_string | 字符串字面量类型可赋给 `string`。 | compile-pass |
| SEM_15_02_016_FAIL_LIT_string_to_literal | `string` 赋给特定字符串字面量类型。 | compile-fail |
| SEM_15_02_017_PASS_TUPLE_tuple_to_tuple_base | 元组可赋给 `Tuple`。 | compile-pass |
| SEM_15_02_018_PASS_TUPLE_longer_to_shorter | 更长元组赋给相同前缀的较短元组。 | compile-pass |
| SEM_15_02_019_FAIL_TUPLE_shorter_to_longer | 较短元组赋给较长元组。 | compile-fail |
| SEM_15_02_020_PASS_UNION_member_to_union | 成员类型赋给联合类型。 | compile-pass |
| SEM_15_02_021_PASS_UNION_smaller_to_larger_union | 较小联合赋给较大联合。 | compile-pass |
| SEM_15_02_022_FAIL_UNION_larger_to_smaller_union | 较大联合赋给较小联合。 | compile-fail |
| SEM_15_02_023_PASS_FUNC_return_covariance | 返回值协变。 | compile-pass |
| SEM_15_02_024_PASS_FUNC_parameter_contravariance | 参数逆变。 | compile-pass |
| SEM_15_02_025_FAIL_FUNC_return_wrong_direction | 返回值方向错误。 | compile-fail |
| SEM_15_02_026_FAIL_FUNC_parameter_wrong_direction | 参数方向错误。 | compile-fail |

## FixedArray、交叉类型、差集类型

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_02_027_PASS_FIXED_ref_element_covariance | `FixedArray<Derived>` 可作为 `FixedArray<Base>`。 | compile-pass |
| SEM_15_02_028_FAIL_FIXED_wrong_direction | `FixedArray<Base>` 赋给 `FixedArray<Derived>`。 | compile-fail |
| SEM_15_02_029_FAIL_FIXED_fixed_resizable_mix | `FixedArray<T>` 与普通 `Array<T>` 混用。 | compile-fail |
| SEM_15_02_030_PASS_INTER_intersection_to_component | 交叉类型可作为其中一个组成类型。 | compile-pass |
| SEM_15_02_031_FAIL_INTER_component_to_intersection | 单个组成类型不能直接作为完整交叉类型。 | compile-fail |
| SEM_15_02_032_PASS_DIFF_disjoint_difference | 满足差集条件的类型赋值。 | compile-pass |
| SEM_15_02_033_FAIL_DIFF_overlap_difference | 与被排除类型有交集时赋值。 | compile-fail |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 名义类/接口 | Java 也偏名义类型；ArkTS 不接受纯结构匹配。 | Swift protocol 也需声明遵循，但 extension/existential 不同。 | `SEM_15_02_034_PASS_CLASS_declared_implements` | `SEM_15_02_035_FAIL_CLASS_structural_match_without_implements` |
| 泛型 variance | Java 使用 use-site wildcard；ArkTS 是声明处 `in`/`out`。 | Swift 泛型容器通常不变。 | `SEM_15_02_035_PASS_GEN_out_covariant_assignment` | `SEM_15_02_037_FAIL_GEN_invariant_as_covariant` |
| 字面量/nullish | Java 没有字符串字面量类型，且 `null` 可赋给引用。 | Swift 的 `nil` 只用于 Optional。 | `SEM_15_02_036_PASS_LIT_literal_union_to_string` | `SEM_15_02_039_FAIL_LIT_null_to_Object` |
| 元组 | Java 无内置元组。 | Swift 元组不按 ArkTS 前缀子类型规则。 | `SEM_15_02_037_PASS_TUPLE_prefix_longer_to_shorter` | `SEM_15_02_041_FAIL_TUPLE_tuple_to_array` |
| 联合 | Java 无源码级 union。 | Swift 用 enum/protocol/optional 替代。 | `SEM_15_02_038_PASS_UNION_union_to_common_base` | `SEM_15_02_043_FAIL_UNION_int_not_number_member` |
| 函数类型 | Java 函数式接口是名义目标类型。 | Swift 函数类型规则不同。 | `SEM_15_02_039_PASS_FUNC_param_contravariance` | `SEM_15_02_045_FAIL_FUNC_optional_required_mismatch` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_02_040_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_02_041_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_02_042_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




