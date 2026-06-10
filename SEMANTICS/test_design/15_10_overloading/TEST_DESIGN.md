# 15.10 重载测试设计

## 测试范围

验证函数、方法、构造器的隐式重载，显式重载声明，重载等价签名，以及模块级 `main` 禁止重载。

## 正向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_10_001_PASS_implicit_function | 同名函数参数类型不同。 | compile-pass |
| SEM_15_10_002_PASS_implicit_method | 同名实例方法重载。 | compile-pass |
| SEM_15_10_003_PASS_implicit_constructor | 多个构造器重载。 | compile-pass |
| SEM_15_10_004_PASS_generic_and_nongeneric_equivalent | 规范允许的泛型与非泛型等价场景。 | compile-pass |
| SEM_15_10_005_PASS_static_method_overload | 静态方法重载。 | compile-pass |

## 反向用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_10_006_FAIL_nongeneric_equivalent | 两个非泛型重载等价签名。 | compile-fail |
| SEM_15_10_007_FAIL_overload_main | 模块级 `main` 重载。 | compile-fail |
| SEM_15_10_008_FAIL_return_only_difference | 只靠返回类型区分重载。 | compile-fail |
| SEM_15_10_009_FAIL_erasure_equivalent_conflict | 擦除或有效签名后等价冲突。 | compile-fail |

## 运行时用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_10_010_RT_function_overload_value | 选中的函数输出指定标记。 | runtime |
| SEM_15_10_011_RT_method_overload_value | 选中的方法输出指定标记。 | runtime |
| SEM_15_10_012_RT_constructor_overload_value | 选中的构造器初始化指定值。 | runtime |

## Swift / Java 差异点

| ArkTS 特性 | Java 差异 | Swift 差异 | 补充正例 | 补充反例 |
|---|---|---|---|---|
| 函数重载 | Java 按参数列表重载，受擦除影响。 | Swift 重载还涉及参数标签和上下文。 | `SEM_15_10_013_PASS_function_overload_by_param` | `SEM_15_10_014_FAIL_return_only_difference` |
| 方法重载 | Java 方法擦除冲突相似。 | Swift 成员重载决议不同。 | `SEM_15_10_014_PASS_static_and_instance_overloads` | `SEM_15_10_016_FAIL_overload_equivalent_methods` |
| 构造器重载 | Java 构造器重载类似，但转换/排名不同。 | Swift initializer 使用标签和委托规则。 | `SEM_15_10_015_PASS_constructor_overload` | `SEM_15_10_018_FAIL_constructor_equivalent_signature` |
| `main` 重载 | Java 可以重载 `main`，启动器选择特定签名。 | Swift 入口模型不同。 | `SEM_15_10_016_PASS_single_main` | `SEM_15_10_020_FAIL_overloaded_main` |

## 补充：static 方法继承/隐藏

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_10_017_FAIL_static_method_not_inherited_by_subclass_name | 按规范描述，static 方法不应作为继承成员参与子类名访问；`Derived.select(26)` 不应解析到 `Base.select(int)`。 | compile-fail |

## 横切补充：智能转换与全局/函数体双重验证

该章节除本章核心规则外，还必须验证智能类型或更精确初始化类型是否会影响本章规则判断。每个因子至少同时覆盖函数体内和顶层/全局场景，防止出现“函数体内按精确类型处理、顶层按声明类型处理”的不一致。

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_10_018_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_10_019_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_10_020_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |





## 归档吸纳补充用例

| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_10_021_FAIL_ARCHIVE_explicit_overload_missing_identifier | 归档吸纳：explicit overload missing identifier。来源 `Overloading\compile-fail\OVERLOAD_FAIL_004_explicit_overload_missing_identifier.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_022_FAIL_ARCHIVE_explicit_overload_non_function | 归档吸纳：explicit overload non function。来源 `Overloading\compile-fail\OVERLOAD_FAIL_005_explicit_overload_non_function.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_023_FAIL_ARCHIVE_explicit_overload_implicit_name | 归档吸纳：explicit overload implicit name。来源 `Overloading\compile-fail\OVERLOAD_FAIL_006_explicit_overload_implicit_name.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_024_FAIL_ARCHIVE_overload_name_same_as_function_not_listed | 归档吸纳：overload name same as function not listed。来源 `Overloading\compile-fail\OVERLOAD_FAIL_007_overload_name_same_as_function_not_listed.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_025_FAIL_ARCHIVE_export_overload_contains_unexported | 归档吸纳：export overload contains unexported。来源 `Overloading\compile-fail\OVERLOAD_FAIL_008_export_overload_contains_unexported.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_026_FAIL_ARCHIVE_public_overload_contains_protected | 归档吸纳：public overload contains protected。来源 `Overloading\compile-fail\OVERLOAD_FAIL_009_public_overload_contains_protected.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_027_FAIL_ARCHIVE_static_overload_non_static_method | 归档吸纳：static overload non static method。来源 `Overloading\compile-fail\OVERLOAD_FAIL_010_static_overload_non_static_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_028_FAIL_ARCHIVE_non_static_overload_static_method | 归档吸纳：non static overload static method。来源 `Overloading\compile-fail\OVERLOAD_FAIL_011_non_static_overload_static_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_029_FAIL_ARCHIVE_class_overload_missing_method | 归档吸纳：class overload missing method。来源 `Overloading\compile-fail\OVERLOAD_FAIL_012_class_overload_missing_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_030_FAIL_ARCHIVE_class_overload_implicit_method_name | 归档吸纳：class overload implicit method name。来源 `Overloading\compile-fail\OVERLOAD_FAIL_013_class_overload_implicit_method_name.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_031_FAIL_ARCHIVE_class_overload_same_name_method_not_listed | 归档吸纳：class overload same name method not listed。来源 `Overloading\compile-fail\OVERLOAD_FAIL_014_class_overload_same_name_method_not_listed.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_032_FAIL_ARCHIVE_ambient_missing_overload_target | 归档吸纳：ambient missing overload target。来源 `Overloading\compile-fail\OVERLOAD_FAIL_016_ambient_missing_overload_target.d.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_033_FAIL_ARCHIVE_main_overload_prohibited | 归档吸纳：main overload prohibited。来源 `Overloading\compile-fail\OVERLOAD_FAIL_025_main_overload_prohibited.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_10_034_PASS_ARCHIVE_implicit_function_by_type | 归档吸纳：implicit function by type。来源 `Overloading\compile-pass\OVERLOAD_PASS_001_implicit_function_by_type.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_10_035_PASS_ARCHIVE_implicit_function_by_arity | 归档吸纳：implicit function by arity。来源 `Overloading\compile-pass\OVERLOAD_PASS_002_implicit_function_by_arity.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_10_036_PASS_ARCHIVE_explicit_function_order | 归档吸纳：explicit function order。来源 `Overloading\compile-pass\OVERLOAD_PASS_003_explicit_function_order.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_10_037_PASS_ARCHIVE_explicit_function_rest | 归档吸纳：explicit function rest。来源 `Overloading\compile-pass\OVERLOAD_PASS_004_explicit_function_rest.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_10_038_PASS_ARCHIVE_generic_explicit_type_arguments | 归档吸纳：generic explicit type arguments。来源 `Overloading\compile-pass\OVERLOAD_PASS_005_generic_explicit_type_arguments.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_10_039_PASS_ARCHIVE_class_explicit_method | 归档吸纳：class explicit method。来源 `Overloading\compile-pass\OVERLOAD_PASS_006_class_explicit_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_10_040_PASS_ARCHIVE_class_static_method | 归档吸纳：class static method。来源 `Overloading\compile-pass\OVERLOAD_PASS_007_class_static_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_10_041_PASS_ARCHIVE_interface_overload_inherited_by_class | 归档吸纳：interface overload inherited by class。来源 `Overloading\compile-pass\OVERLOAD_PASS_008_interface_overload_inherited_by_class.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_10_042_PASS_ARCHIVE_constructor_overload | 归档吸纳：constructor overload。来源 `Overloading\compile-pass\OVERLOAD_PASS_010_constructor_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_10_043_PASS_ARCHIVE_ambient_overload_combined | 归档吸纳：ambient overload declarations are accepted and form callable overload sets in ambient type checking。 | compile-pass |
| SEM_15_10_044_PASS_ARCHIVE_explicit_overload_list_order_over_text_order | 归档吸纳：explicit overload list order over text order。来源 `Overloading\compile-pass\OVERLOAD_PASS_018_explicit_overload_list_order_over_text_order.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
