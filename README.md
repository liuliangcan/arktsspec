# ArkTS 静态语言规范文档库

## 概述

本目录收录了 **ArkTS（Ark Static Language）** 静态语言的完整规范文档与测试设计资料。ArkTS 是一种严格遵循静态类型系统的编程语言，专为 HarmonyOS 应用开发设计，提供强大的类型安全性和编译期检查。

---

## 目录结构

### 核心语言特性

| 目录 | 描述 | 关键内容 |
|------|------|---------|
| **[Types/](./Types/)** | 类型系统 | 数值类型、布尔类型、字符串类型、字符类型、特殊类型、数组类型、联合类型、交集类型、枚举类型、接口类型、类类型、类型别名、泛型类型、类型转换、类型推断 |
| **[Functions/](./Functions/)** | 函数定义 | 函数声明语法、参数类型、返回值类型、同步/异步函数、泛型函数、函数重载、箭头函数、类方法、静态方法、抽象方法、构造函数、Getters/Setters、原生函数 |
| **[Classes/](./Classes/)** | 类定义 | 类声明、字段、方法、继承、访问控制、抽象类、构造函数 |
| **[Interfaces/](./Interfaces/)** | 接口定义 | 接口声明、成员、接口继承、接口实现 |
| **[Expressions/](./Expressions/)** | 表达式 | 运算符、条件表达式、逻辑表达式、关系表达式、算术表达式 |
| **[Statements/](./Statements/)** | 语句 | 控制流语句、循环语句、分支语句、异常处理 |

### 作用域与模块

| 目录 | 描述 | 关键内容 |
|------|------|---------|
| **[Names_Declarations_Scopes/](./Names_Declarations_Scopes/)** | 名称、声明与作用域 | 词法作用域、限定名访问、可见性规则、作用域遮蔽、模块作用域、命名空间作用域、类作用域、函数作用域、块级作用域 |
| **[Namespaces_Modules/](./Namespaces_Modules/)** | 命名空间与模块 | 命名空间声明、模块导出/导入、模块作用域 |

### 高级特性

| 目录 | 描述 | 关键内容 |
|------|------|---------|
| **[Generics/](./Generics/)** | 泛型 | 泛型函数、泛型类、泛型接口、类型参数约束、类型参数默认值 |
| **[Contexts_Conversions/](./Contexts_Conversions/)** | 上下文与转换 | 类型转换上下文、隐式转换、显式转换、类型归一化 |

---

## 核心特性

### 1. 静态类型系统

ArkTS 强制执行严格的静态类型检查：

- **预定义数值类型**：`byte`、`short`、`int`、`long`、`float`、`double`、`number`、`bigint`
- **布尔类型**：`boolean`
- **字符串类型**：`string`
- **特殊类型**：`void`、`null`、`undefined`、`never`
- **集合类型**：`Array<T>`、`FixedArray<T>`（实验性）、`Map<K,V>`、`Set<T>`

**注意**：ArkTS **不支持** `any` 和 `unknown` 类型，必须使用具体类型。

### 2. 严格词法作用域

ArkTS 采用严格词法作用域（Lexical Scope）规则：

- 类成员必须使用限定名访问（`this.member`、`obj.member`、`ClassName.member`）
- 命名空间内声明的实体必须通过 `NamespaceName.X` 访问
- 不允许隐式作用域查找

### 3. 名义类型系统

ArkTS 使用名义类型（Nominal Typing），而非结构化类型：

```typescript
// ❌ 错误：T 和 U 不兼容
class T { name: string = "" }
class U { name: string = "" }
let u: U = new T()

// ✅ 正确：使用接口
interface Nameable { name: string }
class V implements Nameable { name: string = "" }
let v: Nameable = new V()
```

### 4. 数值语义差异

与 TypeScript 不同，ArkTS 的整数除法采用整数语义：

```typescript
let n = 1
console.log(n / 2)
// TypeScript: 输出 0.5（浮点除法）
// ArkTS: 输出 0（整数除法）
```

### 5. 字符类型（实验性）

ArkTS 支持字符类型 `char`，使用特殊语法 `c'...'`：

```typescript
// ✅ 正确
let ch: char = c'A'

// ❌ 错误 - 编译错误
let ch: char = 'A'
```

---

## 实验性特性

以下特性目前处于实验性阶段，可能会在未来版本中更改：

| 特性 | 状态 | 说明 |
|------|------|------|
| `char` 类型 | 实验性 | 32 位 Unicode 码点 |
| `FixedArray<T>` | 实验性 | 固定大小数组，性能优化 |
| 函数重载 | 部分实现 | `frontend_status: Partly` |

---

## 不支持的特性

与 TypeScript 相比，ArkTS 不支持以下特性：

| 特性 | 替代方案 |
|------|---------|
| `any` / `unknown` 类型 | 使用具体类型或联合类型 |
| 调用签名类型 | 使用类 |
| 构造签名类型 | 使用接口 |
| `in` 运算符 | 使用 `instanceof` |
| 解构变量声明 | 先声明再赋值 |
| 对象解构 | 手动提取属性 |
| 私有 `#` 标识符 | 使用 `private` 关键字 |
| `Symbol()` API | 使用类成员 |
| 非标识符属性名 | 使用类或 Map |

---

## 文档格式

本目录包含以下格式的文档：

- **`.md`** - Markdown 规范文档
- **.ets`** - ArkTS 示例代码文件
- `*-test-mindmap.md` - 测试设计思维导图

---

## 使用说明

### 阅读规范

1. 从核心语言特性开始了解（类型、函数、类、接口）
2. 深入作用域与模块规则
3. 掌握高级特性（泛型、上下文转换）

### 编写代码

1. 确保所有变量都有明确的类型注解
2. 使用限定名访问类成员和命名空间实体
3. 避免使用不支持的特性
4. 遵循 ArkTS 名义类型系统规则

### 生成测试用例

使用目录中的思维导图（`*-test-mindmap.md`）作为测试设计参考，覆盖所有规范规则。

---

## 相关资源

- **ArkTS 语言规范**：原始规范文档位于 `D:\arkcompiler\runtime_core\static_core\plugins\ets\doc\spec\`
- **TypeScript 迁移指南**：`D:\arkcompiler\runtime_core\static_core\plugins\ets\doc\cookbook\`
- **HarmonyOS 开发者文档**：https://developer.huawei.com/consumer/cn/harmonyos/

---

## 版本说明

本文档库基于 ArkTS 静态语言规范编写，涵盖规范第 4.3 节（Scopes）及后续相关章节。

---

## 更新日志

| 日期 | 更新内容 |
|------|---------|
| 2024-01 | 初始化文档库 |
| 2024-01 | 添加类型系统完整参考 |
| 2024-01 | 添加函数定义完整参考 |
| 2024-01 | 添加作用域测试设计脑图 |
