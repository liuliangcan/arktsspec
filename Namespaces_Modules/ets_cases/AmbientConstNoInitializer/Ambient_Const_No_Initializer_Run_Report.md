# ArkTS声明文件常量禁止赋值验证报告

## 验证环境

- WSL目录：`/home/xhl/arkcompiler/test/ambient_const_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 编译参数：`--opt-level=2 --extension=ets`

## 正向用例

`compile-pass` 目录下 7 个 `.ets/.d.ets` 文件均编译通过。

本次补充并验证通过的正向用例：

- `AMBIENT_CONST_PASS_003_valid_declare_entity_shapes.d.ets`
- `AMBIENT_CONST_PASS_003_valid_declare_entity_shapes_consumer.ets`
- `AMBIENT_CONST_PASS_004_valid_ambient_callable_indexer.d.ets`
- `AMBIENT_CONST_PASS_005_local_all_ambient_ets.ets`

## 负向用例结果

- `AMBIENT_CONST_FAIL_001_declare_const_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: ambientConstFail001Count`
- `AMBIENT_CONST_FAIL_002_declare_let_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: ambientConstFail002Text`
- `AMBIENT_CONST_FAIL_003_declare_const_no_type.d.ets`：`ESE1111 Missing type annotation for the 'ambientConstFail003Count'.`
- `AMBIENT_CONST_FAIL_004_namespace_const_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: value`
- `AMBIENT_CONST_FAIL_005_namespace_let_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: text`
- `AMBIENT_CONST_FAIL_006_class_static_field_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: value`
- `AMBIENT_CONST_FAIL_007_class_instance_field_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: field`
- `AMBIENT_CONST_FAIL_008_import_invalid_declare_consumer.ets`：`ESE125125 Initializers are not allowed in ambient contexts: ambientConstFail001Count`
- `AMBIENT_CONST_FAIL_010_declare_function_body.d.ets`：`ESY0331 Ambient functions, constructors, and methods cannot have bodies. Ambient modules and namespaces can contain only ambient declarations.`
- `AMBIENT_CONST_FAIL_011_declare_function_missing_return_type.d.ets`：`ESE0018 Native and Declare methods should have explicit return type.`
- `AMBIENT_CONST_FAIL_012_declare_function_default_parameter.d.ets`：`ESY0328 A parameter initializer is only allowed in a function or constructor implementation.`
- `AMBIENT_CONST_FAIL_013_class_method_body.d.ets`：`ESY0331 Ambient functions, constructors, and methods cannot have bodies. Ambient modules and namespaces can contain only ambient declarations.`
- `AMBIENT_CONST_FAIL_015_redundant_declare_inside_ambient_namespace.d.ets`：`ESY0104 A 'declare' modifier cannot be used in an already ambient context.`

## KNOWN_ISSUE

以下用例按 ArkTS 静态规范应编译失败，但当前 WSL 编译通过，已在用例中以 `KNOWN_ISSUE` 标记：

- `AMBIENT_CONST_FAIL_009_mixed_ambient_and_non_ambient.ets`：规范要求模块中出现顶层 ambient declaration 时，其他声明也必须是 ambient，且不能有顶层语句；当前编译器允许 `declare let` 与普通 `function` 混用。
- `AMBIENT_CONST_FAIL_014_enum_member_initializer.d.ets`：规范要求 ambient enum member 不能带 initializer；当前编译器允许 `export declare enum E { A = 14 }`。
