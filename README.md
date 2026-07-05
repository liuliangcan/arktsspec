# ArkTS Static Spec Guard

`arkts-static` 是一个基于 **ArkTS 静态语言规范** 建设的看护测试工程，主要用于沉淀 ArkTS 静态语言特性的规范整理、测试设计、示例代码、正向/负向编译用例以及问题记录。

本仓库面向 ArkTS 静态语言测试场景，目标是为后续语言特性验证、编译器行为看护、规范回归测试和测试用例补充提供可持续维护的测试资产。

---

## 项目目标

- 基于 ArkTS 静态语言规范整理测试点。
- 按语言特性沉淀正向、负向、边界和组合用例。
- 验证 Parser、Checker、编译、运行时等阶段的规范符合性。
- 记录规范预期与实际实现之间的差异。
- 为后续新增 ArkTS 静态语言需求提供可复用的测试工程基础。

---

## 覆盖范围

当前仓库主要覆盖以下 ArkTS 静态语言特性：

- 类型系统
- 名称、声明与作用域
- 命名空间与模块
- 类
- 接口
- 枚举
- 泛型
- 表达式
- 语句
- 错误处理
- 上下文与类型转换
- 语义规则
- JSON 相关行为
- 注解
- 实验性特性
- ArkTS 静态示例代码

---

## 仓库结构

```text
arkts-static/
├── ArktsStaticCode/              # ArkTS 静态语言示例代码
├── Types/                        # 类型系统相关内容
├── Classes/                      # 类相关内容
├── Interfaces/                   # 接口相关内容
├── Generics/                     # 泛型相关内容
├── ENUMERATIONS/                 # 枚举相关内容
├── Expressions/                  # 表达式相关内容
├── Statements/                   # 语句相关内容
├── Names_Declarations_Scopes/    # 名称、声明与作用域
├── Namespaces_Modules/           # 命名空间与模块
├── Contexts_Conversions/         # 上下文与类型转换
├── Error_Handling/               # 错误处理
├── SEMANTICS/                    # 语义相关专项
├── JSON/                         # JSON 相关专项
├── EXPERIMENTTAL/                # 实验性特性
├── Annotations/                  # 注解相关内容
├── AI辅助发现问题汇总表.md        # 问题汇总记录
├── 快速查询指南.md               # 仓库内容快速查询
└── 测试因子checklist.md          # 测试因子检查清单
```

---

## 内容类型

仓库中通常包含以下内容：

- 测试设计文档：记录测试目标、测试因子、覆盖矩阵和边界分析。
- 测试脑图：按语言特性整理测试点，便于补充和回溯。
- 正向用例：验证符合规范的 ArkTS 静态代码应编译或运行成功。
- 负向用例：验证违反规范的代码应在编译阶段报错。
- 边界用例：覆盖跨模块、继承、泛型、重载、类型归一化等组合场景。
- 问题记录：记录规范预期、实际结果、疑似缺陷和待确认项。

---

## 使用方式

1. 按语言特性进入对应目录。
2. 优先阅读测试设计、测试脑图和 README。
3. 根据 `compile-pass`、`compile-fail`、`runtime`、`known-issues` 等目录查看用例。
4. 在 WSL 或本地 ArkTS 静态编译环境中使用 `es2panda`、`arklink` 或已有脚本验证。
5. 若发现实际结果与预期不一致，补充日志、问题说明和复现用例。

---

## 新增测试点流程

1. 阅读 ArkTS 静态语言规范，明确规则来源。
2. 抽象测试因子，设计正向、负向、边界和组合场景。
3. 在对应语言特性目录下补充测试设计和用例。
4. 在 WSL 编译环境中执行验证，记录实际结果。
5. 对确认问题放入 `known-issues` 或问题汇总文档。
6. 更新测试设计、脑图、运行报告和用例清单。

---

## 用例组织建议

建议按语言特性和预期结果组织：

```text
ets_cases/
├── compile-pass/     # 预期编译通过
├── compile-fail/     # 预期编译失败
├── runtime/          # 需要运行验证
├── modules/          # 跨文件 helper 或导入导出场景
├── ambient/          # .d.ets 声明文件相关场景
└── known-issues/     # 已确认或待确认的问题用例
```

跨模块用例建议将 helper 文件放在 `modules/` 或专项目录中，并在测试报告中说明依赖关系。

---

## 用例命名建议

建议使用稳定、可检索的命名方式：

```text
<FEATURE>_PASS_<编号>_<场景描述>.ets
<FEATURE>_FAIL_<编号>_<场景描述>.ets
<FEATURE>_KNOWN_ISSUE_<编号>_<问题描述>.ets
```

示例：

```text
DCR_PASS_001_function_default_enum_private_import.ets
DCR_FAIL_001_function_explicit_enum_without_import.ets
DCR_KNOWN_ISSUE_001_annotation_const_default_rejected.ets
```

---

## 适用对象

- ArkTS 静态语言测试工程师
- 编译器 Parser / Checker / 语义分析开发人员
- 语言规范验证人员
- 需求测试设计与回归看护人员
- XTS 或编译器用例转化维护人员

---

## 后续规划

- 持续补充 ArkTS 静态语言规范覆盖用例。
- 完善跨模块、声明文件、泛型、重载、类型系统等组合场景。
- 将已确认问题沉淀为稳定回归用例。
- 完善 WSL 编译验证、运行验证和链接验证流程。
- 持续维护问题汇总表和测试因子 checklist。

