# ArkTS 静态类型全集测试因子抽象

## 目标

“类型全集”不能只等价于 `spec/types.md` 中列出的类型语法。测试设计时更实用的抽象是：凡是能在静态分析中产生类型、约束类型、承载类型或作为上下文目标类型的语言实体，都可以作为类型测试因子。

因此，类型因子分为两类：

| 类型因子类别 | 定义 | 典型用途 |
|--------------|------|----------|
| 类型语法因子 | 可以直接写在类型注解、类型别名、泛型实参、函数签名等位置 | 参数类型、返回值类型、field 类型、局部变量类型 |
| 类型来源因子 | 表达式或声明经静态类型系统分析后得到的类型 | 赋值兼容、重载解析、泛型推断、smart cast、对象字面量上下文 |

## 类型语法因子集合

| 类别 | 因子 |
|------|------|
| 预定义数值类型 | `byte`, `short`, `int`, `long`, `float`, `double`, `number`, `bigint` |
| 基础值类型 | `boolean`, `string`, `char` |
| 顶层/特殊类型 | `Any`, `Object`, `Function`, `Tuple`, `void`, `null`, `undefined`, `never` |
| 数组类型 | `T[]`, `Array<T>`, `readonly T[]`, `FixedArray<T>` |
| tuple 类型 | `[T1, T2]`, `readonly [T1, T2]`, `[]`, `Tuple` |
| 函数类型 | `() => R`, `(p: T) => R`, `(p?: T) => R`, `(...p: T[]) => R` |
| 函数 receiver 类型 | function type with receiver，适用于 receiver function 相关语义测试 |
| union 类型 | `T | U`, `T | null`, `T | undefined`, `(function type) | undefined` |
| keyof 类型 | `keyof C` |
| 字面量类型 | string literal type，例如 `"arkts"` |
| 用户定义类型 | `class`, `interface`, `enum`, `type alias` |
| 泛型类型 | 类型参数 `T`、`T extends U`、`C<T>`、`I<T>` |
| utility types | `Awaited<T>`, `NonNullable<T>`, `Partial<T>`, `Required<T>`, `Readonly<T>`, `Record<K,V>`, `ReturnType<T>` |
| 模块/声明类型 | import 引入类型、ambient `declare` 类型、`.d.ets` 中声明的类型 |

## 类型来源因子集合

| 来源因子 | 静态类型抽象 | 应组合测试的场景 |
|----------|--------------|------------------|
| lambda 表达式 | 函数类型实例 | 变量赋值、函数参数、返回值、数组元素、union 成员、重载实参 |
| 函数声明 | 具名函数的函数类型 / `Function` | 赋给函数类型变量、传参、ReturnType、重载 |
| 方法声明 | 类/接口方法签名 | override、overload、receiver、接口实现 |
| 构造调用 `new C()` | 类实例类型 | 父子类赋值、接口实现、泛型参数、object/Any |
| 对象字面量 | class/interface/Record 上下文类型 | 字段匹配、方法默认实现、`this`、可选属性、readonly |
| 数组字面量 | `Array<T>` 或上下文数组类型 | 元素类型推断、上下文类型、readonly、union |
| tuple 字面量 | tuple 类型 | 长度、元素类型、readonly、Tuple 超类、instanceof |
| 枚举成员 | enum 类型或 enum 值类型上下文 | enum 赋值、比较、union、字符串/数值 enum |
| 类型别名引用 | 被别名展开后的目标类型 | union normalization、erasure、重载等价签名 |
| 泛型实例化表达式 | 类型参数替换后的实例类型 | 泛型约束、擦除、subtyping、assignability |
| import/declare 实体 | 外部声明提供的静态类型 | 跨文件 interface/class/type/enum/function 使用 |
| smart cast 结果 | 控制流窄化后的 smart type | `instanceof`、null/undefined check、overload resolution |

## lambda 为什么属于类型全集因子

ArkTS 规范中 lambda 表达式的类型是 function type。lambda 本身不是一种新的“类型语法”，但它是函数类型实例的主要来源，因此在测试因子建模中必须作为独立来源因子管理。

典型组合：

```typescript
let f: (x: int) => int = (x: int): int => x + 1

function acceptLambda(f: (x: int) => int): int {
  return f(1)
}

let funcs: Array<(x: int) => int> = [
  (x: int): int => x + 1,
  (x: int): int => x * 2
]

type LambdaOrNull = ((x: int) => int) | null
let maybeLambda: LambdaOrNull = null
```

## 不支持/负向来源因子

| 因子 | 结论 |
|------|------|
| TypeScript 小写 `any` | 不支持，ArkTS 使用大写 `Any` |
| `unknown` | 不支持 |
| 交叉类型 `T & U` | 不支持，使用接口继承替代 |
| 内联对象类型 `{ field: T }` | 不支持，使用 `interface` 或 `class` 显式声明 |

## 后续组合测试建议

对每个类型因子，至少组合以下位置：

| 组合位置 | 示例 |
|----------|------|
| 局部变量类型 | `let x: T = value` |
| class field 类型 | `class C { f: T }` |
| interface property 类型 | `interface I { p: T }` |
| 函数参数类型 | `function f(p: T)` |
| 函数返回类型 | `function f(): T` |
| lambda 参数/返回类型 | `let f: (p: T) => T` |
| 泛型实参 | `Box<T>`, `Array<T>` |
| union 成员 | `T | null`, `T | U` |
| overload 参数 | `overload f { fT, fU }` |
| import/declare 使用 | `import { T } from "./declare.d.ets"` |
