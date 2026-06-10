# 15.13 静态初始化测试设计

## 测试范围

验证类、namespace 和 module 的初始化触发点、执行顺序，以及静态初始化安全性。包含初始化器中与智能类型和全局状态的交互。

## 运行时用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_13_001_RT_static_field_triggers | 访问静态字段触发初始化。 | runtime |
| SEM_15_13_002_RT_static_method_triggers | 调用静态方法触发初始化。 | runtime |
| SEM_15_13_003_RT_new_triggers | 创建实例触发类初始化。 | runtime |
| SEM_15_13_004_RT_namespace_function_triggers | 访问 namespace 成员触发 namespace 初始化。 | runtime |
| SEM_15_13_005_RT_module_variable_triggers | 访问 module 变量或函数触发 module 初始化。 | runtime |
| SEM_15_13_006_RT_static_init_calls_smart_function | 静态初始化器调用内部使用局部智能类型的函数。 | runtime |

## 编译用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_13_007_PASS_ordered_static_fields | 静态字段按顺序初始化。 | compile-pass |
| SEM_15_13_008_PASS_function_local_init_logic | 初始化器委托给局部智能类型安全的函数。 | compile-pass |
| SEM_15_13_009_FAIL_static_forward_read | 编译期可检测的静态字段前向读取。 | compile-fail |
| SEM_15_13_010_FAIL_top_level_forward_read | 顶层变量初始化前读取。 | compile-fail |
| SEM_15_13_011_FAIL_static_block_uninitialized_read | 静态块读取尚未初始化字段。 | compile-fail |
| SEM_15_13_012_FAIL_global_init_smart_assumption | 全局初始化依赖不稳定智能类型状态。 | compile-fail |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 类初始化触发 | Java 类初始化类似但不完全相同。 | Swift static/global 初始化通常是 lazy。 | `SEM_15_13_013_RT_static_method_trigger` | `SEM_15_13_014_FAIL_wrong_order_assumption` |
| namespace/module 初始化 | Java 没有 ArkTS namespace/module 初始化模型。 | Swift module/global 初始化不同。 | `SEM_15_13_014_RT_namespace_member_trigger` | `SEM_15_13_016_FAIL_namespace_initializer_assumed_without_use` |
| 初始化安全 | Java 循环初始化中可能暴露默认值。 | Swift 通过不同规则防止 use-before-init。 | `SEM_15_13_015_PASS_ordered_static_fields` | `SEM_15_13_018_FAIL_static_forward_read` |
| 智能类型交互 | Java 没有全局智能缩窄等价规则。 | Swift 顶层 flow 不是 ArkTS 智能类型状态。 | `SEM_15_13_016_PASS_initializer_uses_local_smart_function` | `SEM_15_13_020_FAIL_global_init_smart_assumption` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_13_017_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_13_018_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_13_019_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




