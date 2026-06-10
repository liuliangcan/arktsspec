# 15.11 重载决议测试设计

## 测试范围

验证重载集形成顺序和“第一个有效匹配”规则。该章节必须包含运行时用例，因为 ArkTS 与 Java/Swift 的重载选择策略差异明显。

## 运行时正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_11_001_RT_broad_before_narrow | 宽泛重载写在窄重载前。 | 选择宽泛重载 |
| SEM_15_11_002_RT_narrow_before_broad | 窄重载写在宽泛重载前。 | 选择窄重载 |
| SEM_15_11_003_RT_generic_before_nongeneric | 泛型重载在非泛型重载前。 | 选择泛型 |
| SEM_15_11_004_RT_nongeneric_before_generic | 非泛型重载在泛型重载前。 | 选择非泛型 |
| SEM_15_11_005_RT_interface_super_order | 接口重载集包含父接口方法顺序。 | 输出指定标记 |
| SEM_15_11_006_RT_class_instance_order | 类实例重载集按类、父类、父接口顺序。 | 输出指定标记 |
| SEM_15_11_007_RT_static_method_order | 静态方法重载集顺序。 | 输出指定标记 |
| SEM_15_11_008_RT_constructor_order | 构造器重载集顺序。 | 输出指定标记 |
| SEM_15_11_009_RT_receiver_vs_method | receiver 函数和方法同时存在时的方法重载集。 | 输出指定标记 |
| SEM_15_11_010_RT_overload_override_dynamic | 静态重载选择加动态重写分派。 | 输出指定标记 |

## 反向和告警用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_11_011_FAIL_no_valid_overload | 没有任何重载接受当前实参。 | compile-fail |
| SEM_15_11_012_FAIL_missing_required_all | 所有重载都缺少必选参数。 | compile-fail |
| SEM_15_11_013_FAIL_excess_arg_all | 多余参数导致所有重载无效。 | compile-fail |
| SEM_15_11_014_FAIL_not_assignable_all | 实参不可赋给任何重载形参。 | compile-fail |
| SEM_15_11_015_WARN_unreachable_entity | 后面的重载永远不可达。 | compile-warn |
| SEM_15_11_016_WARN_broad_hides_narrow | 宽泛重载排在前导致窄重载不可达。 | compile-warn |

## 智能类型交互用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_11_017_RT_function_smart_selects_subtype | 函数局部智能类型选择子类型重载。 | runtime |
| SEM_15_11_018_RT_declared_type_selects_base | 没有智能缩窄时按声明类型选择父类型重载。 | runtime |
| SEM_15_11_019_FAIL_global_not_narrowed_for_overload | 全局变量缩窄不应稳定影响重载选择。 | compile-fail |
| SEM_15_11_020_RT_reassignment_changes_selection | 重新赋值后不应使用旧智能类型选择重载。 | runtime |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 重载集形成 | Java 收集候选后选最具体。 | Swift 使用标签、上下文和排名。 | `SEM_15_11_021_RT_class_instance_order` | `SEM_15_11_022_FAIL_identifier_not_single_entity` |
| 第一个有效匹配 | Java 可能选择后面更具体的重载。 | Swift 不使用 ArkTS 文本顺序优先规则。 | `SEM_15_11_022_RT_broad_before_narrow_selects_broad` | `SEM_15_11_024_FAIL_no_valid_overload` |
| 不可达告警 | Java 没有同类“顺序导致不可达”告警。 | Swift 诊断规则不同。 | `SEM_15_11_023_WARN_broad_hides_narrow` | `SEM_15_11_026_FAIL_invalid_signature_not_warning` |
| 重载加重写 | Java 也区分编译期重载和运行期重写，但重载排名不同。 | Swift 分派和重载选择不同。 | `SEM_15_11_024_RT_static_select_dynamic_dispatch` | `SEM_15_11_028_FAIL_runtime_type_used_without_smart_cast` |

## 新增因子：智能类型与 receiver overload resolution 交互

背景：已发现 `let d: Derived = new Derived(); let b: Base = d; b.pick(9)` 在顶层和函数体内行为不一致。按静态语言惯例和 Java 对比，overload set 应基于 receiver 的声明静态类型 `Base`，不应因为运行时对象或初始化精确类型是 `Derived` 而选择子类新增 overload。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_11_025_RT_receiver_declared_base_function_scope | 函数体内 `let b: Base = d` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_026_RT_receiver_declared_base_top_level | 顶层 `let b: Base = d` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_027_RT_receiver_declared_base_direct_new_function | 函数体内 `let b: Base = new Derived()` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_028_RT_receiver_declared_base_parameter_function | 函数参数 `b: Base` 接收 `Derived` 实参后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_029_RT_receiver_declared_base_from_return_function | 函数返回 `Derived` 但赋给 `Base` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_030_RT_receiver_declared_base_field_access | 字段声明为 `Base` 且保存 `Derived` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_031_RT_receiver_declared_base_local_copy_global | 全局 `Derived` 复制到函数局部 `Base` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_032_RT_receiver_declared_base_after_reassignment | `Base` 局部变量先保存 `Derived` 再重新赋值为 `Base`，调用 overload 应选择 `Base` overload set。 | runtime |
| SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call | `Base` 局部变量由 `Derived` 初始化后经历普通函数调用，调用 overload 仍应基于声明类型。 | runtime |
| SEM_15_11_034_RT_receiver_declared_base_explicit_cast | `Derived` 显式 cast 为 `Base` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_035_RT_receiver_declared_derived_still_derived | receiver 声明类型为 `Derived` 时调用 overload，应选择 `Derived` overload set，作为对照正例。 | runtime |
| SEM_15_11_036_RT_receiver_smart_instanceof_selects_derived | `Base` receiver 经过 `instanceof Derived` 显式缩窄后调用 overload，可选择 `Derived` overload set。 | runtime |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_11_037_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_11_038_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_11_039_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |
| SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function | 函数体内 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |





## 归档吸纳补充用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_11_041_FAIL_ARCHIVE_object_method_reject_null | 归档吸纳：object method reject null。来源 `NullishOverloadResolution\compile-fail\SEM_FAIL_001_object_method_reject_null.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_042_FAIL_ARCHIVE_object_method_reject_undefined | 归档吸纳：object method reject undefined。来源 `NullishOverloadResolution\compile-fail\SEM_FAIL_002_object_method_reject_undefined.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_043_PASS_ARCHIVE_null_selects_inherited_generic_method | 归档吸纳：null selects inherited generic method。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_001_null_selects_inherited_generic_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_044_PASS_ARCHIVE_undefined_selects_inherited_generic_method | 归档吸纳：undefined selects inherited generic method。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_002_undefined_selects_inherited_generic_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_045_PASS_ARCHIVE_explicit_null_generic_selects_parent | 归档吸纳：explicit null generic selects parent。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_003_explicit_null_generic_selects_parent.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_046_PASS_ARCHIVE_object_selects_child_overload | 归档吸纳：object selects child overload。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_004_object_selects_child_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic | 归档吸纳：parent static type keeps parent generic。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_005_parent_static_type_keeps_parent_generic.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_048_PASS_ARCHIVE_parent_static_type_null_keeps_parent_generic | 归档吸纳：parent static type null keeps parent generic。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_006_parent_static_type_null_keeps_parent_generic.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_049_RT_ARCHIVE_null_selects_inherited_generic_method | 归档吸纳：null selects inherited generic method。来源 `NullishOverloadResolution\runtime\SEM_RT_001_null_selects_inherited_generic_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | runtime |
| SEM_15_11_050_RT_ARCHIVE_undefined_selects_inherited_generic_method | 归档吸纳：undefined selects inherited generic method。来源 `NullishOverloadResolution\runtime\SEM_RT_002_undefined_selects_inherited_generic_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | runtime |
| SEM_15_11_051_RT_ARCHIVE_explicit_null_generic_selects_parent | 归档吸纳：explicit null generic selects parent。来源 `NullishOverloadResolution\runtime\SEM_RT_003_explicit_null_generic_selects_parent.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | runtime |
| SEM_15_11_052_RT_ARCHIVE_object_selects_child_overload | 归档吸纳：object selects child overload。来源 `NullishOverloadResolution\runtime\SEM_RT_004_object_selects_child_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | runtime |
| SEM_15_11_053_RT_ARCHIVE_parent_static_type_keeps_parent_generic | 归档吸纳：parent static type keeps parent generic。来源 `NullishOverloadResolution\runtime\SEM_RT_005_parent_static_type_keeps_parent_generic.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | runtime |
| SEM_15_11_054_RT_ARCHIVE_parent_static_type_null_keeps_parent_generic | 归档吸纳：parent static type null keeps parent generic。来源 `NullishOverloadResolution\runtime\SEM_RT_006_parent_static_type_null_keeps_parent_generic.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | runtime |
| SEM_15_11_055_FAIL_ARCHIVE_no_matching_function | 归档吸纳：no matching function。来源 `Overloading\compile-fail\OVERLOAD_FAIL_001_no_matching_function.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_056_FAIL_ARCHIVE_return_type_not_used_for_resolution | 归档吸纳：return type not used for resolution。来源 `Overloading\compile-fail\OVERLOAD_FAIL_003_return_type_not_used_for_resolution.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_057_FAIL_ARCHIVE_constructor_no_matching | 归档吸纳：constructor no matching。来源 `Overloading\compile-fail\OVERLOAD_FAIL_015_constructor_no_matching.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_058_FAIL_ARCHIVE_union_common_member_overloaded | 归档吸纳：union common member overloaded。来源 `Overloading\compile-fail\OVERLOAD_FAIL_017_union_common_member_overloaded.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_059_FAIL_ARCHIVE_receiver_overload_method_call | 归档吸纳：receiver overload method call。来源 `Overloading\compile-fail\OVERLOAD_FAIL_018_receiver_overload_method_call.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload | 归档吸纳：static method not inherited for overload。来源 `Overloading\compile-fail\OVERLOAD_FAIL_026_static_method_not_inherited_for_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_061_FAIL_ARCHIVE_receiver_same_name_instance_method | 归档吸纳：receiver same name instance method。来源 `Overloading\compile-fail\OVERLOAD_FAIL_027_receiver_same_name_instance_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload | 归档吸纳：subclass reorders explicit overload。来源 `Overloading\compile-pass\OVERLOAD_PASS_009_subclass_reorders_explicit_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_063_PASS_ARCHIVE_receiver_function_overload_as_function | 归档吸纳：receiver function overload as function。来源 `Overloading\compile-pass\OVERLOAD_PASS_012_receiver_function_overload_as_function.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_064_PASS_ARCHIVE_overload_set_warning_unreachable | 归档吸纳：overload set warning unreachable。来源 `Overloading\compile-pass\OVERLOAD_PASS_017_overload_set_warning_unreachable.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_065_PASS_ARCHIVE_interface_extends_order | 归档吸纳：interface extends order。来源 `Overloading\compile-pass\OVERLOAD_PASS_019_interface_extends_order.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_066_PASS_ARCHIVE_interface_override_dedup | 归档吸纳：interface override dedup。来源 `Overloading\compile-pass\OVERLOAD_PASS_020_interface_override_dedup.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_067_PASS_ARCHIVE_class_parent_before_interface | 归档吸纳：class parent before interface。来源 `Overloading\compile-pass\OVERLOAD_PASS_021_class_parent_before_interface.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_068_PASS_ARCHIVE_receiver_instance_method_priority_combined | 归档吸纳：method-call syntax should prefer the instance method; receiver function remains callable as a normal function。 | compile-pass |
| SEM_15_11_069_PASS_ARCHIVE_overload_resolution_then_override_dispatch | 归档吸纳：overload resolution then override dispatch。来源 `Overloading\compile-pass\OVERLOAD_PASS_023_overload_resolution_then_override_dispatch.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_070_PASS_ARCHIVE_super_static_no_override_dispatch | 归档吸纳：super static no override dispatch。来源 `Overloading\compile-pass\OVERLOAD_PASS_024_super_static_no_override_dispatch.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_071_PASS_ARCHIVE_direct_supertypes_only | 归档吸纳：direct supertypes only。来源 `Overloading\compile-pass\OVERLOAD_PASS_025_direct_supertypes_only.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_072_PASS_ARCHIVE_declared_receiver_type_top_level | 归档吸纳：declared receiver type top level。来源 `Overloading\compile-pass\OVERLOAD_PASS_026_declared_receiver_type_top_level.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body | 归档吸纳：declared receiver type function body。来源 `Overloading\compile-pass\OVERLOAD_PASS_027_declared_receiver_type_function_body.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
