# ArkTS禁止隐式导出用例验证报告

## 验证环境

- WSL目录：`/home/xhl/arkcompiler/test/export_no_implicit_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 编译参数：`--opt-level=2 --extension=ets`

## 正向用例

`compile-pass` 目录下所有 `.ets` 文件编译通过。

## 负向用例结果

以下用例按规范预期编译失败，且 WSL 已读取到实际错误信息：

- `EXPORT_FAIL_001_unexported_class_consumer.ets`：`ESE0355 Imported element not exported 'ExportFail001HiddenClass'`
- `EXPORT_FAIL_002_renamed_original_not_visible_consumer.ets`：`ESE0356 Cannot find imported element 'ExportFail002Internal'`
- `EXPORT_FAIL_003_namespace_nonexported_qualified.ets`：`ESE0206 'hidden' is not exported in 'ExportFail003NS'`
- `EXPORT_FAIL_004_exported_namespace_hidden_member.ets`：`ESE0206 'hidden' is not exported in 'ExportFail004NS'`
- `EXPORT_FAIL_005_exported_variable_no_explicit_type.ets`：`ESE71336 Exported variable 'exportFail005Value' requires type annotation.`
- `EXPORT_FAIL_006_exported_function_no_return_type.ets`：`ESE71336 Exported function 'exportFail006Function' requires type annotation.`
- `EXPORT_FAIL_007_exported_variable_unexported_type.ets`：`ESE1236581 Type 'ExportFail007HiddenType' used in export declaration(s) is not exported.`
- `EXPORT_FAIL_008_exported_function_unexported_param_type.ets`：`ESE1236581 Type 'ExportFail008HiddenType' used in export declaration(s) is not exported.`
- `EXPORT_FAIL_009_exported_generic_unexported_constraint.ets`：`ESE1236581 Type 'ExportFail009HiddenType' used in export declaration(s) is not exported.`
- `EXPORT_FAIL_010_exported_extends_unexported_base.ets`：`ESE1236581 Type 'ExportFail010HiddenBase' used in export declaration(s) is not exported.`
- `EXPORT_FAIL_013_multiple_default_exports.ets`：`ESE0374 Only one default export is allowed in a module`
- `EXPORT_FAIL_014_reexport_hidden_consumer.ets`：`ESE0355 Imported element not exported 'ExportFail014Hidden'`
- `EXPORT_FAIL_015_export_star_does_not_export_hidden_consumer.ets`：`ESE0356 Cannot find imported element 'ExportFail015Hidden'`
- `EXPORT_FAIL_016_exported_type_alias_unexported_type.ets`：`ESE1236581 Type 'ExportFail016HiddenType' used in export declaration(s) is not exported.`
- `EXPORT_FAIL_017_exported_getter_no_return_type.ets`：`ESE71336 Exported function 'value' requires type annotation.`
- `EXPORT_FAIL_018_public_field_unexported_type.ets`：`ESE1236581 Type 'ExportFail018HiddenType' used in export declaration(s) is not exported.`
- `EXPORT_FAIL_019_protected_method_unexported_return_type.ets`：`ESE1236581 Type 'ExportFail019HiddenType' used in export declaration(s) is not exported.`
- `EXPORT_FAIL_021_nested_namespace_inner_not_exported.ets`：`ESE0206 'Inner' is not exported in 'ExportFail021Outer'`
- `EXPORT_FAIL_022_nested_namespace_member_not_exported.ets`：`ESE0206 'Value' is not exported in 'Inner'`

## 待反馈开发

以下用例按规范应编译失败，但当前 WSL 编译通过，已在用例中以 `KNOWN_ISSUE` 标记：

- `EXPORT_FAIL_011_exported_implements_unexported_interface.ets`：导出 class `implements` 未导出 interface，规范要求报错，实际通过。
- `EXPORT_FAIL_012_export_type_value_binding.ets`：`export type` 绑定值声明，规范要求报错，实际通过。
- `EXPORT_FAIL_020_exported_interface_extends_unexported.ets`：导出 interface `extends` 未导出 interface，规范要求报错，实际通过。

## 说明

跨文件用例中的 provider 文件用于提供导入源，本身是资源文件，单独编译通过不作为失败判断。部分 barrel 文件在单独编译时不会触发完整依赖校验，应以 consumer 编译结果作为跨文件导出约束判断。
