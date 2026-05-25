# ArkTS导出实体类型显式约束验证报告

## 验证环境

- WSL目录：`/home/xhl/arkcompiler/test/export_type_explicit_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 编译参数：`--opt-level=2 --extension=ets`

## 正向用例

`compile-pass` 目录下 7 个 `.ets` 文件均编译通过。

## 负向用例结果

以下负向用例已按 WSL 实际错误信息回填 `@expect-error`：

- `EXPORT_TYPE_FAIL_001_exported_let_no_type.ets`：`ESE71336 Exported variable 'exportTypeFail001Value' requires type annotation.`
- `EXPORT_TYPE_FAIL_002_exported_const_no_type.ets`：`ESE71336 Exported variable 'exportTypeFail002Text' requires type annotation.`
- `EXPORT_TYPE_FAIL_003_exported_function_no_return_type.ets`：`ESE71336 Exported function 'exportTypeFail003Add' requires type annotation.`
- `EXPORT_TYPE_FAIL_004_exported_function_param_no_type.ets`：`ESY0194 Parameter declaration should have an explicit type annotation.`
- `EXPORT_TYPE_FAIL_005_export_directive_let_no_type.ets`：`ESE71336 Exported variable 'exportTypeFail005Value' requires type annotation.`
- `EXPORT_TYPE_FAIL_006_export_directive_function_no_return_type.ets`：`ESE71336 Exported function 'exportTypeFail006Read' requires type annotation.`
- `EXPORT_TYPE_FAIL_007_public_field_no_type.ets`：`ESE71336 Exported class property 'value' requires type annotation.`
- `EXPORT_TYPE_FAIL_008_protected_field_no_type.ets`：`ESE71336 Exported class property 'value' requires type annotation.`
- `EXPORT_TYPE_FAIL_009_public_method_no_return_type.ets`：`ESE71336 Exported function 'read' requires type annotation.`
- `EXPORT_TYPE_FAIL_010_protected_method_no_return_type.ets`：`ESE71336 Exported function 'read' requires type annotation.`
- `EXPORT_TYPE_FAIL_011_getter_no_return_type.ets`：`ESE71336 Exported function 'value' requires type annotation.`
- `EXPORT_TYPE_FAIL_012_setter_param_no_type.ets`：`ESY0194 Parameter declaration should have an explicit type annotation.`
- `EXPORT_TYPE_FAIL_013_interface_method_no_return_type.ets`：`ESE71336 Exported function 'run' requires type annotation.`
- `EXPORT_TYPE_FAIL_014_interface_default_method_no_return_type.ets`：`ESE71336 Exported function 'echo' requires type annotation.`
- `EXPORT_TYPE_FAIL_015_namespace_exported_let_no_type.ets`：`ESE71336 Exported class property 'value' requires type annotation.`
- `EXPORT_TYPE_FAIL_016_namespace_exported_function_no_return_type.ets`：`ESE71336 Exported function 'read' requires type annotation.`
- `EXPORT_TYPE_FAIL_017_interface_getter_no_return_type.ets`：`ESE71336 Exported function 'value' requires type annotation.`
- `EXPORT_TYPE_FAIL_018_interface_setter_param_no_type.ets`：`ESY0194 Parameter declaration should have an explicit type annotation.`

## 说明

普通 `interface` 默认方法使用“方法体”表示默认实现，不使用 `default` 关键字；`default` 关键字用于 ambient declare interface 的声明文件形态。
