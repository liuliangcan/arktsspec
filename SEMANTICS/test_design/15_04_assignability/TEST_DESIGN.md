# 15.4 可赋值性测试设计

## 测试范围

验证 `T1` 是否可赋给 `T2`。覆盖子类型赋值、隐式转换、nullish、union、显式 cast 以及智能类型对赋值的影响。

## 正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_04_001_PASS_subtype_assignment | 子类型赋给父类型。 | compile-pass |
| SEM_15_04_002_PASS_numeric_widening | 合法数值拓宽赋值。 | compile-pass |
| SEM_15_04_003_PASS_literal_to_base | 字面量类型赋给基础类型。 | compile-pass |
| SEM_15_04_004_PASS_member_to_union | 成员类型赋给联合类型。 | compile-pass |
| SEM_15_04_005_PASS_explicit_cast_assignment | 显式 cast 后再赋值。 | compile-pass |
| SEM_15_04_006_PASS_function_scope_narrowed_assign | 函数局部变量缩窄后赋给缩窄目标。 | compile-pass |
| SEM_15_04_007_PASS_local_copy_then_narrow | 全局或字段复制到局部变量后再缩窄赋值。 | compile-pass |

## 反向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_04_008_FAIL_super_to_sub | 父类型赋给子类型。 | compile-fail |
| SEM_15_04_009_FAIL_numeric_narrowing | 隐式数值窄化。 | compile-fail |
| SEM_15_04_010_FAIL_unrelated_assignment | 无关类型赋值。 | compile-fail |
| SEM_15_04_011_FAIL_nullish_to_object | `T | undefined` 赋给 `Object`。 | compile-fail |
| SEM_15_04_012_FAIL_union_missing_member | 联合类型包含目标类型不接受的成员。 | compile-fail |
| SEM_15_04_013_FAIL_global_narrowing_assumed | 假设全局变量缩窄后稳定。 | compile-fail |
| SEM_15_04_014_FAIL_reassignment_kills_narrowing | 缩窄后重新赋值，再按缩窄类型赋值。 | compile-fail |
| SEM_15_04_015_FAIL_call_side_effect_kills_narrowing | 函数调用可能修改被缩窄变量。 | compile-fail |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 子类型赋值 | Java 类/接口赋值类似。 | Swift 更依赖精确类型或显式转换。 | `SEM_15_04_016_PASS_declared_subtype_assignment` | `SEM_15_04_017_FAIL_supertype_to_subtype` |
| 数值转换 | Java 有 primitive widening，但数值体系不同。 | Swift 通常要求显式数值转换。 | `SEM_15_04_017_PASS_valid_numeric_widening` | `SEM_15_04_019_FAIL_double_to_int` |
| nullish | Java `null` 可赋给引用类型。 | Swift `nil` 只能赋给 Optional。 | `SEM_15_04_018_PASS_undefined_to_nullish_union` | `SEM_15_04_021_FAIL_nullish_to_Object` |
| 智能赋值 | Java pattern variable 是流作用域局部变量。 | Swift 用 `if let`/`as?` 生成稳定绑定。 | `SEM_15_04_019_PASS_local_smart_assign` | `SEM_15_04_023_FAIL_reassignment_kills_smart_assign` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_04_020_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_04_021_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_04_022_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




