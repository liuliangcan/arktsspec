# 15.5 不变、协变和逆变测试设计

## 测试范围

验证 variance 在泛型类型、函数类型和重写兼容签名中的影响。

## 正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_05_001_PASS_return_covariance | 返回类型允许协变。 | compile-pass |
| SEM_15_05_002_PASS_parameter_contravariance | 函数参数类型允许逆变。 | compile-pass |
| SEM_15_05_003_PASS_override_return_covariant | 方法重写返回子类型。 | compile-pass |
| SEM_15_05_004_PASS_override_param_contravariant | 方法重写参数使用父类型。 | compile-pass |
| SEM_15_05_005_PASS_declared_generic_variance | 泛型声明处 `in`/`out` 生效。 | compile-pass |

## 反向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_05_006_FAIL_return_contravariant | 返回类型方向反了。 | compile-fail |
| SEM_15_05_007_FAIL_parameter_covariant | 参数类型方向反了。 | compile-fail |
| SEM_15_05_008_FAIL_invariant_as_covariant | 把默认不变泛型当协变使用。 | compile-fail |
| SEM_15_05_009_FAIL_invariant_as_contravariant | 把默认不变泛型当逆变使用。 | compile-fail |
| SEM_15_05_010_FAIL_constraint_variance_wrong | 泛型约束与 variance 方向不兼容。 | compile-fail |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 泛型声明处 variance | Java 主要使用 use-site wildcard。 | Swift 泛型容器通常不变。 | `SEM_15_05_011_PASS_out_T_covariant` | `SEM_15_05_012_FAIL_invariant_used_as_out` |
| 函数签名 variance | Java 函数式接口是名义目标类型。 | Swift 函数 variance 存在但规则不同。 | `SEM_15_05_012_PASS_param_contravariant_function` | `SEM_15_05_014_FAIL_return_contravariant_function` |
| 重写 variance | Java 参数变化会变成重载，不是重写。 | Swift 重写签名更严格。 | `SEM_15_05_013_PASS_override_param_supertype` | `SEM_15_05_016_FAIL_override_param_subtype` |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_05_014_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_05_015_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_05_016_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




