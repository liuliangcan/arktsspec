# 声明上下文与使用上下文解析验证报告

## 验证环境

- Windows 源目录：`C:\Users\Administrator\Desktop\arkts-spec\SEMANTICS\ets_cases\DeclarationContextResolution`
- WSL 验证目录：`/home/xhl/arkcompiler/test/declaration_context_resolution`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 命令形式：`es2panda --extension=ets --output=<abc> <case>.ets`

## 普通用例验证结果

本轮普通用例包含 `compile-pass`、`compile-fail` 和可单文件编译的 `ambient` 边界文件，不包含 `known-issues`。

```text
TOTAL=35
PASS=35
FAIL=0
```

覆盖范围：

- 函数默认参数：enum、const、namespace import、rename import。
- 构造函数默认参数：外部 `new C()`、子类 `super()`。
- 字段初始化器：实例字段、static 字段。
- 方法默认参数：普通方法、继承方法、override 方法。
- overload：导出 overload alias 的成员签名依赖声明模块 enum。
- 注解：enum 默认值、enum[] 默认值、显式未导入 enum 负向。
- type alias / union：导出 union 的成员类型已导出但使用处未导入。
- 泛型默认类型：默认类型已导出但使用处未导入。
- 负向对照：使用处显式引用未导入 enum、const、class、interface、type alias、generic default helper type。
- export 边界：导出 type alias 或泛型默认类型引用非导出类型时，编译器报 `ESE1236581`。
- ambient：一致声明可单文件编译；mismatch 单文件不失败，需后续 arklink 验证。

## 新增负向实际错误摘要

| 用例 | 实际错误 |
|---|---|
| `DCR_FAIL_006_annotation_explicit_enum_without_import.ets` | `ESE0012 Invalid value for annotation field`，`ESE0143 Unresolved reference DcrEnum` |
| `DCR_FAIL_007_function_explicit_const_without_import.ets` | `ESE0127 No matching call signature`，`ESE0143 Unresolved reference DCR_CONST_VALUE` |
| `DCR_FAIL_008_use_site_class_type_without_import.ets` | `ESE0371 Cannot find type 'DcrExportedClassSymbol'` |
| `DCR_FAIL_009_use_site_interface_type_without_import.ets` | `ESE0371 Cannot find type 'DcrExportedInterfaceSymbol'` |
| `DCR_FAIL_010_use_site_type_alias_without_import.ets` | `ESE0371 Cannot find type 'DcrPublicUnion'` |
| `DCR_FAIL_011_generic_explicit_private_type_without_import.ets` | `ESE0371 Cannot find type 'DcrGenericPrivateInner'` |
| `DCR_FAIL_012_type_alias_export_private_type.ets` | `ESE1236581 Type used in export declaration(s) is not exported` |
| `DCR_FAIL_013_generic_default_private_type_export.ets` | `ESE1236581 Type used in export declaration(s) is not exported` |

## Known Issue

`known-issues/DCR_KNOWN_ISSUE_001_annotation_const_default_rejected.ets`

设计预期：注解字段默认值如果引用 `const int`，按“常量表达式”理解应可在声明上下文解析并通过。

当前实际输出：

```text
[dcr_annotation_defaults.ets:9:16] Semantic error ESE0012: Invalid value for annotation field, expected a constant literal.
```

当前编译命令返回码为 `0`，但输出中包含 semantic error。该场景建议作为 spec/实现一致性问题进一步确认：注解默认值是否只允许 literal，还是应允许可编译期求值的 `const`。

## Ambient Link 边界

`ambient/DCR_AMBIENT_BOUNDARY_001_annotation_mismatch_default_use.ets` 单文件编译通过，不能证明 `.d.ets` 与 `.ets` 默认值一致性检查已生效。

后续若要验证 `.d.ets` 与实现文件默认值不一致，应使用 arklink/link 流程，而不是仅用 `es2panda --extension=ets` 单文件编译。

## 结论

除已记录的注解 `const` 默认值边界外，补齐后的声明上下文解析用例均符合预期。当前没有发现新的明确实现缺陷；`DCR_KNOWN_ISSUE_001` 需要规范负责人确认常量表达式定义是否覆盖 `const`。

