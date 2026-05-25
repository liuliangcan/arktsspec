# ArkTS声明文件常量禁止赋值验证报告

## 验证环境

- WSL目录：`/home/xhl/arkcompiler/test/ambient_const_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 编译参数：`--opt-level=2 --extension=ets`

## 正向用例

`compile-pass` 目录下 3 个 `.ets/.d.ets` 文件均编译通过。

## 负向用例结果

- `AMBIENT_CONST_FAIL_001_declare_const_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: ambientConstFail001Count`
- `AMBIENT_CONST_FAIL_002_declare_let_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: ambientConstFail002Text`
- `AMBIENT_CONST_FAIL_003_declare_const_no_type.d.ets`：`ESE1111 Missing type annotation for the 'ambientConstFail003Count'.`
- `AMBIENT_CONST_FAIL_004_namespace_const_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: value`
- `AMBIENT_CONST_FAIL_005_namespace_let_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: text`
- `AMBIENT_CONST_FAIL_006_class_static_field_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: value`
- `AMBIENT_CONST_FAIL_007_class_instance_field_initializer.d.ets`：`ESE125125 Initializers are not allowed in ambient contexts: field`
- `AMBIENT_CONST_FAIL_008_import_invalid_declare_consumer.ets`：`ESE125125 Initializers are not allowed in ambient contexts: ambientConstFail001Count`
