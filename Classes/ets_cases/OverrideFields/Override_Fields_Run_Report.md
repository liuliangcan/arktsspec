# ArkTS Override Fields 用例验证报告

## 验证环境

- WSL目录：`/home/xhl/arkcompiler/test/override_field_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 编译参数：`--opt-level=2 --extension=ets`

## 正向用例

`compile-pass` 目录下 6 个 `.ets` 文件均编译通过。

## 运行语义用例

`runtime` 目录下 3 个 `.ets` 文件均编译通过，覆盖：

- 父类引用、子类引用、接口引用读取同一覆盖字段值。
- 父类引用写字段后，子类引用和接口引用读取一致。
- 父类字段 initializer 与子类覆盖字段 initializer 均执行，最终值为子类初始化值。

## 负向用例结果

以下负向用例已按 WSL 实际错误信息回填 `@expect-error`：

- `OVERRIDE_FIELD_FAIL_001_no_super_field.ets`：`ESE49702 The 'override' modifier is invalid here because the base class ... does not declare this member.`
- `OVERRIDE_FIELD_FAIL_002_different_type.ets`：`ESE52491 ... overriding type is not compatible with the base type.`
- `OVERRIDE_FIELD_FAIL_003_subtype_not_allowed.ets`：`ESE52491 ... overriding type is not compatible with the base type.`
- `OVERRIDE_FIELD_FAIL_004_public_overrides_protected.ets`：`ESE1600001 Access modifier ... must be the same.`
- `OVERRIDE_FIELD_FAIL_005_protected_overrides_public.ets`：`ESE1600001 Access modifier ... must be the same.`
- `OVERRIDE_FIELD_FAIL_006_static_override_instance.ets`：`ESE225047 Static field field cannot override base field.`
- `OVERRIDE_FIELD_FAIL_007_instance_override_static.ets`：`ESE49702 The 'override' modifier is invalid here because the base class ... does not declare this member.`
- `OVERRIDE_FIELD_FAIL_008_no_explicit_initialization.ets`：`ESE1049305 An overridden field 'field' must be initialized explicitly...`
- `OVERRIDE_FIELD_FAIL_009_getter_overrides_field.ets`：`ESE45073 ... overridden here ... as an accessor.`
- `OVERRIDE_FIELD_FAIL_010_setter_overrides_field.ets`：`ESE45073 ... overridden here ... as an accessor.`

## 结论

本轮新增 Override Fields 专项中，编译正向和运行语义用例均通过；负向用例均按规范预期编译失败，未发现需要标记 `KNOWN_ISSUE` 的场景。
