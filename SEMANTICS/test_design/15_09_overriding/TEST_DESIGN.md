# 15.9 重写测试设计

## 测试范围

验证类和接口中的重写、访问控制、签名兼容、返回协变、参数逆变，以及有效签名冲突。

## 正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_09_001_PASS_exact_override | 完全相同签名重写。 | compile-pass |
| SEM_15_09_002_PASS_return_covariance | 重写方法返回子类型。 | compile-pass |
| SEM_15_09_003_PASS_parameter_contravariance | 重写方法参数使用父类型。 | compile-pass |
| SEM_15_09_004_PASS_protected_to_public | 访问级别从 protected 放宽为 public。 | compile-pass |
| SEM_15_09_005_PASS_interface_override | 接口方法重写兼容。 | compile-pass |
| SEM_15_09_006_PASS_one_method_overrides_multiple | 一个方法同时重写多个兼容方法。 | compile-pass |

## 反向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_09_007_FAIL_param_count_mismatch | 参数个数不一致。 | compile-fail |
| SEM_15_09_008_FAIL_param_wrong_direction | 参数 variance 方向错误。 | compile-fail |
| SEM_15_09_009_FAIL_return_wrong_direction | 返回父类型。 | compile-fail |
| SEM_15_09_010_FAIL_access_reduction | public 降为 protected/private。 | compile-fail |
| SEM_15_09_011_FAIL_private_override | 把父类 private 方法当作可重写方法。 | compile-fail |
| SEM_15_09_012_FAIL_erased_signature_conflict | 有效签名冲突但不满足重写兼容。 | compile-fail |

## 运行时用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_09_013_RT_dynamic_override | 父类引用调用子类重写实现。 | runtime |
| SEM_15_09_014_RT_overload_plus_override | 先静态选择重载，再动态分派重写。 | runtime |
| SEM_15_09_015_RT_unoverridden_overload | 未重写的重载调用父类实现。 | runtime |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 类方法重写 | Java 参数类型变化不是重写。 | Swift 要求显式 `override` 且签名更严格。 | `SEM_15_09_016_PASS_exact_class_override` | `SEM_15_09_017_FAIL_private_method_override_assumed` |
| 接口重写 | Java default method 冲突规则不同。 | Swift protocol refinement 模型不同。 | `SEM_15_09_017_PASS_subinterface_compatible_override` | `SEM_15_09_019_FAIL_Object_public_method_in_interface` |
| 重写兼容签名 | Java 只支持返回协变，不支持参数逆变作为重写。 | Swift 通常不允许参数 variance 重写。 | `SEM_15_09_018_PASS_param_contravariant_override` | `SEM_15_09_021_FAIL_param_covariant_override` |
| 有效签名冲突 | Java 擦除冲突相似但范围不同。 | Swift 重载同一性不同。 | `SEM_15_09_019_PASS_one_method_overrides_multiple` | `SEM_15_09_023_FAIL_erased_signature_conflict` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_09_020_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_09_021_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_09_022_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




