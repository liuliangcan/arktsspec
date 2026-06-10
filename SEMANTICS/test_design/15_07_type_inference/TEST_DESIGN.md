# 15.7 类型推断测试设计

## 测试范围

验证常量表达式、变量初始化、返回类型、lambda、数组字面量、对象字面量以及智能类型参与时的类型推断。

## 正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_07_001_PASS_infer_int_initializer | `let x = 1` 推断为默认整数类型。 | compile-pass |
| SEM_15_07_002_PASS_target_numeric_initializer | 目标类型引导数字字面量。 | compile-pass |
| SEM_15_07_003_PASS_array_literal_inference | 根据数组元素推断数组类型。 | compile-pass |
| SEM_15_07_004_PASS_return_same_type | 所有 return 路径类型一致。 | compile-pass |
| SEM_15_07_005_PASS_return_common_supertype | 多个返回路径可推断公共父类型。 | compile-pass |
| SEM_15_07_006_PASS_lambda_return_inference | lambda 返回类型可推断。 | compile-pass |
| SEM_15_07_007_PASS_function_smart_return_expressible | 函数局部智能类型参与返回推断且类型可表达。 | compile-pass |
| SEM_15_07_008_PASS_explicit_return_avoids_smart_issue | 显式返回类型避免不可表达智能类型问题。 | compile-pass |

## 反向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_07_009_FAIL_native_missing_return_type | native 函数缺少返回类型。 | compile-fail |
| SEM_15_07_010_FAIL_missing_return_path | 存在没有 return 的执行路径。 | compile-fail |
| SEM_15_07_011_FAIL_unexpressible_smart_return | 推断结果是不可表达的智能类型。 | compile-fail |
| SEM_15_07_012_FAIL_standalone_object_literal | 对象字面量没有目标类型。 | compile-fail |
| SEM_15_07_013_FAIL_incompatible_return_branches | 不同返回分支无法推断合法类型。 | compile-fail |
| SEM_15_07_014_FAIL_global_condition_initializer | 全局初始化依赖条件缩窄。 | compile-fail |
| SEM_15_07_015_FAIL_reassignment_before_return | return 前重新赋值导致智能类型失效。 | compile-fail |

## 运行时用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_07_016_RT_inferred_return_value | 推断返回值运行结果正确。 | runtime |
| SEM_15_07_017_RT_lambda_inferred_return_value | lambda 推断返回值正确。 | runtime |
| SEM_15_07_018_RT_smart_branch_return | 智能分支返回执行路径正确。 | runtime |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 常量数值推断 | Java 字面量窄化和重载推断不同。 | Swift 数字字面量由协议和上下文驱动。 | `SEM_15_07_019_PASS_byte_target_127` | `SEM_15_07_020_FAIL_byte_target_128` |
| union 目标推断 | Java 无 union 目标类型。 | Swift 无通用 union 类型。 | `SEM_15_07_020_PASS_int_or_double_target` | `SEM_15_07_022_FAIL_numeric_union_ambiguous` |
| 返回类型推断 | Java 方法必须显式写返回类型。 | Swift 允许部分函数/闭包推断，但边界不同。 | `SEM_15_07_021_PASS_all_paths_common_supertype` | `SEM_15_07_024_FAIL_missing_return_path` |
| 字面量推断 | Java 有数组初始化器但无对象字面量。 | Swift collection literal 推断不同。 | `SEM_15_07_022_PASS_object_literal_with_class_target` | `SEM_15_07_026_FAIL_standalone_object_literal` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_07_023_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_07_024_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_07_025_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




