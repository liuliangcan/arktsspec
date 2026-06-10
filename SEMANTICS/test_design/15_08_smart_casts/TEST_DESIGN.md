# 15.8 智能转换和智能类型测试设计

## 测试范围

这是高优先级章节。验证智能类型计算、类型表达式、交叉类型、差集类型、控制流图、类型表达式化简，以及局部变量、全局变量、字段、getter、闭包和循环中的稳定性差异。

## 函数局部正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_08_001_PASS_FUNC_instanceof_class | 局部变量经 `instanceof` 类缩窄后调用子类方法。 | compile-pass |
| SEM_15_08_002_PASS_FUNC_instanceof_interface | 局部变量经 `instanceof` 接口缩窄后调用接口方法。 | compile-pass |
| SEM_15_08_003_PASS_FUNC_nullish_check | `x != null` 或等价检查移除 nullish 部分。 | compile-pass |
| SEM_15_08_004_PASS_FUNC_else_difference | `else` 分支使用差集类型。 | compile-pass |
| SEM_15_08_005_PASS_FUNC_nested_narrowing | 嵌套条件累积智能类型。 | compile-pass |
| SEM_15_08_006_PASS_FUNC_return_guard_narrowing | 提前 return 后缩窄后续代码。 | compile-pass |
| SEM_15_08_007_PASS_FUNC_local_copy_of_field | 字段复制到局部后缩窄使用。 | compile-pass |
| SEM_15_08_008_PASS_FUNC_local_copy_of_global | 全局变量复制到局部后缩窄使用。 | compile-pass |

## 反向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_08_009_FAIL_FUNC_outside_branch | 在缩窄分支外使用智能类型。 | compile-fail |
| SEM_15_08_010_FAIL_FUNC_reassignment_kills | 缩窄后重新赋值。 | compile-fail |
| SEM_15_08_011_FAIL_FUNC_write_uses_declared_type | 写入时使用声明类型，而不是智能类型。 | compile-fail |
| SEM_15_08_012_FAIL_FUNC_loop_leak | 循环内缩窄泄漏到循环外。 | compile-fail |
| SEM_15_08_013_FAIL_FUNC_closure_mutation | 闭包可能修改缩窄变量。 | compile-fail |
| SEM_15_08_014_FAIL_FUNC_unexpressible_return | 推断返回类型为不可表达智能类型。 | compile-fail |

## 全局、字段和运行时用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_08_015_PASS_GLOBAL_function_reads_global_then_local_copy | 函数内读取全局变量到局部，再缩窄局部。 | compile-pass |
| SEM_15_08_016_FAIL_GLOBAL_top_level_instanceof_then_member | 顶层缩窄全局变量后直接调用子类型方法。 | compile-fail |
| SEM_15_08_017_PASS_FIELD_local_copy_this_field | `this.f` 复制到局部后缩窄。 | compile-pass |
| SEM_15_08_018_FAIL_FIELD_this_field_after_method_call | 字段缩窄后方法调用可能修改字段。 | compile-fail |
| SEM_15_08_019_FAIL_FIELD_getter_not_stable | 假设 getter 多次读取稳定。 | compile-fail |
| SEM_15_08_020_RT_true_branch | 运行时 true 分支调用子类型方法。 | runtime |
| SEM_15_08_021_RT_false_branch | 运行时 false 分支不调用子类型方法。 | runtime |
| SEM_15_08_022_RT_smart_overload | 智能类型影响重载选择。 | runtime |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 类型表达式 | Java 不暴露通用交叉/差集智能类型表达式。 | Swift 通过新绑定表达缩窄，不使用 ArkTS 差集类型。 | `SEM_15_08_023_PASS_instanceof_intersection` | `SEM_15_08_024_FAIL_unexpressible_smart_return` |
| 控制流缩窄 | Java pattern variable 是流作用域。 | Swift `if let`/`guard let` 作用域显式。 | `SEM_15_08_024_PASS_guard_return_narrows_after` | `SEM_15_08_026_FAIL_outside_branch_use` |
| nullish 缩窄 | Java null check 不生成 union-minus-null 类型。 | Swift Optional unwrap 生成新值。 | `SEM_15_08_025_PASS_nullish_removed_local` | `SEM_15_08_028_FAIL_nullish_removed_without_check` |
| 存储稳定性 | Java pattern variable 是局部变量，不是字段。 | Swift 常用局部绑定避免字段不稳定。 | `SEM_15_08_026_PASS_copy_field_to_local` | `SEM_15_08_030_FAIL_getter_assumed_stable` |
| 副作用 | Java 也会因赋值影响 flow fact。 | Swift 捕获可变状态规则不同。 | `SEM_15_08_027_PASS_no_side_effect_between_check_and_use` | `SEM_15_08_032_FAIL_closure_or_call_mutates_value` |

## 新增因子：声明类型与初始化精确类型不一致

背景：已发现 overload 场景中，`let b: Base = new Derived()` 或 `let b: Base = d` 在函数体内可能被实现当作更精确的 `Derived` 使用，而顶层语句不一定如此。该问题应作为智能类型稳定性专项覆盖。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_08_028_FAIL_function_declared_base_init_derived_member | 函数体内 `let b: Base = new Derived()` 后，未经过 `instanceof` 不应访问 `Derived` 独有成员。 | compile-fail |
| SEM_15_08_029_FAIL_function_declared_base_init_derived_assign | 函数体内 `let b: Base = new Derived()` 后，不应赋给 `Derived` 变量。 | compile-fail |
| SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member | 函数体内 `let b: Base = d`，其中 `d: Derived`，未缩窄不应访问 `Derived` 独有成员。 | compile-fail |
| SEM_15_08_031_FAIL_top_level_declared_base_init_derived_member | 顶层 `let b: Base = new Derived()` 后，未经过 `instanceof` 不应访问 `Derived` 独有成员。 | compile-fail |
| SEM_15_08_032_FAIL_parameter_declared_base_member | 函数参数 `b: Base` 即使实参为 `Derived`，函数体内也不应直接访问 `Derived` 独有成员。 | compile-fail |
| SEM_15_08_033_PASS_function_declared_base_instanceof_member | 函数体内 `b: Base` 经过 `instanceof Derived` 后可访问 `Derived` 独有成员。 | compile-pass |
| SEM_15_08_034_PASS_function_declared_base_reassigned_base | 函数体内 `b: Base = new Derived()` 后重新赋值为 `Base`，后续按 `Base` 使用。 | compile-pass |
| SEM_15_08_035_FAIL_function_declared_base_after_call_member | 函数体内 `b: Base = d` 后发生函数调用，不能假设仍保持 `Derived` 精确类型。 | compile-fail |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_08_036_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_08_037_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow | 函数体内 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_08_039_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |




