# 声明上下文与使用上下文解析总结报告

## 背景

本专项来源于注解默认值跨模块问题：导出注解字段默认值引用导出文件中的枚举成员，使用文件只导入注解、不导入枚举时，旧实现错误编译失败。

示例：

```ts
// export.ets
export declare enum Reu {
  def = 0
}

export @interface Res {
  mem: Reu = Reu.def
}

// main.ets
import { Res } from "./export"

@Res
class A {}
```

根因抽象为：声明处的默认值、初始化器、类型签名等在使用点被隐式复制、补全、实例化或延迟检查时，编译器可能错误使用使用处作用域解析声明处依赖。

## 核心判定原则

- 正向原则：声明处能解析的依赖，使用处只要导入公开实体即可，不需要额外导入公开实体内部依赖。
- 负向原则：使用处显式写出的表达式或类型名，必须在使用处可访问，否则应编译失败。
- 诊断原则：声明内部错误应定位声明文件；使用处显式引用错误应定位使用文件。

## 覆盖范围

本专项已覆盖以下测试因子：

| 测试因子 | 覆盖情况 |
|---|---|
| 被引用实体类型 | enum、const、class、interface、type alias、generic helper type |
| 引用位置 | 注解默认值、函数默认参数、构造函数默认参数、方法默认参数、字段初始化器、static 字段初始化器、overload 签名、泛型默认类型、type alias / union |
| 使用方式 | named import、namespace import、rename import、只导入公开实体不导入内部依赖 |
| 模块结构 | 直接跨文件、模块私有 import、导出实体引用导出依赖、导出实体错误暴露非导出依赖 |
| 边界场景 | ambient `.d.ets` 一致声明、ambient mismatch 单文件边界、注解 const 默认值边界 |

## 用例统计

目录：

```text
C:\Users\Administrator\Desktop\arkts-spec\SEMANTICS\ets_cases\DeclarationContextResolution
```

当前文件数量：

```text
compile-pass: 16
compile-fail: 13
ambient: 6
known-issues: 1
modules: 10
文档/manifest: 5
```

## WSL 验证结果

验证目录：

```text
/home/xhl/arkcompiler/test/declaration_context_resolution
```

编译器：

```text
/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda
```

普通用例验证结果：

```text
TOTAL=35
PASS=35
FAIL=0
```

说明：普通用例包含 `compile-pass`、`compile-fail` 和可单文件编译的 `ambient` 文件，不包含 `known-issues`。

## 问题汇总

| ID | 问题/边界 | 当前结果 | 结论 |
|---|---|---|---|
| DCR_KNOWN_ISSUE_001 | 注解字段默认值引用 `const int` | 输出 `ESE0012 Invalid value for annotation field, expected a constant literal` | 需确认 spec 中 `constant expression` 是否应包含 `const` |
| DCR_AMBIENT_BOUNDARY_001 | `.d.ets` 与 `.ets` 注解默认值不一致 | 单文件 `es2panda` 编译通过 | 单文件编译不能证明一致性检查，需要 arklink/link 验证 |
| Export private type boundary | 导出 type alias 暴露非导出 class | 编译失败，`ESE1236581` | 符合导出实体类型约束 |
| Generic default private type boundary | 导出泛型默认类型引用非导出 class | 编译失败，`ESE1236581` | 符合导出实体类型约束 |

## 当前结论

除 `DCR_KNOWN_ISSUE_001` 需要规范负责人确认外，补齐后的声明上下文解析用例均符合预期，未发现新的明确实现缺陷。

本专项已将原注解问题扩展到默认参数、字段初始化器、方法继承/override、overload、type alias、泛型默认类型、导出约束和使用处显式引用负向对照，能够作为后续同类回归的基础用例集。

## 后续建议

- 使用 arklink 补充 ambient mismatch 的链接阶段验证。
- 将 `DCR_KNOWN_ISSUE_001` 反馈给规范/开发确认：注解字段默认值是否只允许 literal，还是允许可编译期求值的 `const`。
- 后续若新增“声明处表达式被复制到使用点”的编译器优化，应优先复跑本目录用例。

