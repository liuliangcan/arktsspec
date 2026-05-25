# Ambient Declaration Import Usage 验证报告

## 验证环境

- WSL 目录：`/home/xhl/arkcompiler/test/interface_ets_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 验证方式：对导入 `.d.ets` 的正向用例执行 compile-only，对负向用例执行 compile-fail 检查。

## 正向用例结果

| 用例 | 预期 | 实际 | 结论 |
| --- | --- | --- | --- |
| `AMBIENT_DECL_PASS_001_import_class_function_variable.ets` | 编译通过 | 编译通过 | 通过 |
| `AMBIENT_DECL_PASS_002_import_enum_namespace_type_alias.ets` | 编译通过 | 编译通过，存在 excessive cast warning | 通过 |
| `AMBIENT_DECL_PASS_003_import_generic_declarations.ets` | 编译通过 | 编译通过 | 通过 |
| `AMBIENT_DECL_PASS_004_import_interface_extends_object_literal.ets` | 编译通过 | 编译通过 | 通过 |

说明：这些用例主要验证 `.d.ets` 导入后的编译期类型使用。当前单文件运行脚本不会自动加载声明文件对应的非 ambient 实现模块，因此不把运行结果作为本组用例判断依据。

## 负向用例结果

| 用例 | 预期 | WSL 实际结果 | 结论 |
| --- | --- | --- | --- |
| `AMBIENT_DECL_FAIL_001_variable_initializer.ets` | 编译失败 | `ESE125125: Initializers are not allowed in ambient contexts` | 符合预期 |
| `AMBIENT_DECL_FAIL_002_invalid_function_declaration.ets` | 编译失败 | `ESE0018` / `ESY0328` / `ESY0331` | 符合预期 |
| `AMBIENT_DECL_FAIL_003_invalid_class_member.ets` | 编译失败 | `ESE125125` / `ESY0331` / `ESE0083` | 符合预期 |
| `AMBIENT_DECL_FAIL_004_enum_member_initializer.ets` | 编译失败 | 编译成功 | 不符合规范，待反馈开发 |
| `AMBIENT_DECL_FAIL_005_missing_inherited_interface_method.ets` | 编译失败 | `ESE0256: Interface has methods` | 符合预期 |

## 待反馈问题

`AMBIENT_DECL_FAIL_004_enum_member_initializer.ets` 暴露当前工具链与规范不一致：

- 规范 `spec/ambients.md` 说明 ambient enum 成员不能有 initializer。
- 当前 `declare enum BadAmbientEnum { Red = 1, Green }` 编译成功。

建议反馈开发：ambient enum 成员初始化器应触发 compile-time error。
