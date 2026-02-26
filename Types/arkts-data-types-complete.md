# ArkTS 静态语言数据类型完整参考

> 严格遵循 ArkTS 静态语言规范
> 对应示例代码：[arkts-data-types-complete.ets](./arkts-data-types-complete.ets)

## 目录

1. [类型分类](#类型分类)
2. [预定义数值类型](#预定义数值类型)
3. [布尔类型](#布尔类型)
4. [字符串类型](#字符串类型)
5. [字符类型（实验性）](#字符类型实验性)
6. [特殊类型](#特殊类型)
7. [数组类型](#数组类型)
8. [联合类型](#联合类型)
9. [交集类型](#交集类型)
10. [枚举类型](#枚举类型)
11. [接口类型](#接口类型)
12. [类类型](#类类型)
13. [类型别名](#类型别名)
14. [泛型类型](#泛型类型)
15. [类型转换](#类型转换)
16. [类型推断](#类型推断)
17. [默认值](#默认值)
18. [类型总结速查表](#类型总结速查表)

---

## 类型分类

ArkTS 类型系统分为以下几类：

| 分类 | 说明 | 示例 |
|------|------|------|
| **预定义数值类型** | 语言内置的数值类型 | `byte`, `short`, `int`, `long`, `float`, `double`, `number`, `bigint` |
| **布尔类型** | 布尔值 | `boolean` |
| **字符串类型** | 文本数据 | `string` |
| **字符类型** | 单个字符（实验性） | `char` |
| **特殊类型** | 具有特殊用途的类型 | `void`, `null`, `undefined`, `never` |
| **数组类型** | 集合类型 | `Array<T>`, `FixedArray<T>`, `readonly T[]`, 元组 |
| **复合类型** | 由其他类型组合而成 | `T \| U`, `T & U` |
| **用户定义类型** | 开发者自定义的类型 | `class`, `interface`, `enum`, `type` |
| **泛型类型** | 参数化类型 | `<T>` |

⚠️ **重要：ArkTS 不支持的类型**
- `any` - 不支持，必须使用具体类型
- `unknown` - 不支持，必须使用具体类型

---

## 预定义数值类型

### 数值类型一览表

| 类型 | 描述 | 大小 | 范围 | 示例 |
|------|------|------|------|------|
| `byte` | 8 位有符号整数 | 8 bits | -128 到 127 (-2^7 到 2^7-1) | `let b: byte = 42` |
| `short` | 16 位有符号整数 | 16 bits | -32,768 到 32,767 (-2^15 到 2^15-1) | `let s: short = 1000` |
| `int` | 32 位有符号整数 | 32 bits | -2,147,483,648 到 2,147,483,647 (-2^31 到 2^31-1) | `let i: int = 100000` |
| `long` | 64 位有符号整数 | 64 bits | -9,223,372,036,854,775,808 到 9,223,372,036,854,775,807 (-2^63 到 2^63-1) | `let l: long = 9000000000n` |
| `float` | 32 位 IEEE 754 浮点数 | 32 bits | 约 ±3.4 × 10^38 | `let f: float = 3.14f` |
| `double` | 64 位 IEEE 754 浮点数 | 64 bits | 约 ±1.8 × 10^308 | `let d: double = 3.14159` |
| `number` | `double` 的类型别名 | 64 bits | 同 `double` | `let n: number = 3.14` |
| `bigint` | 任意精度整数 | 无限制 | 无限制 | `let big: bigint = 9007199254740993n` |

### 数值类型特点

**整数字面量默认类型推断规则**：

| 字面量 | TypeScript | ArkTS |
|--------|-----------|-------|
| `1` | `number` | `int` |
| `1.0` | `number` | `double` |
| `2147483647` | `number` | `int` |
| `2147483648` | `number` | `long` |

```typescript
let a: int = 42              // OK
let b: int = 0x7FFF_FFFF     // OK (max int: 2147483647)
let c: long = 0x8000_0000n   // 需要 long (超出 int 范围)

// 类型推断
let inferredInt = 42           // 推断为 int
let inferredDouble = 3.14      // 推断为 double
let inferredLong = 2147483648  // 推断为 long (超出 int 范围)
```

**浮点数字面量**：
- `double` 类型：使用普通小数语法
- `float` 类型：需要 `f` 后缀

```typescript
let pi: double = 3.14159     // double
let e: float = 2.718f        // float (必须有 f 后缀)
```

**数值语义差异**：

```typescript
let n = 1
console.log(n / 2)
// TypeScript: 输出 0.5（浮点除法）
// ArkTS: 输出 0（整数除法）
```

---

## 布尔类型

| 类型 | 描述 | 可能值 | 默认值 | 示例 |
|------|------|--------|--------|------|
| `boolean` | 布尔值 | `true`, `false` | `false` | `let flag: boolean = true` |

```typescript
let boolTrue: boolean = true
let boolFalse: boolean = false
let boolFromExpr: boolean = 1 < 2
let boolFromEquality: boolean = 5 === 5
let boolFromLogic: boolean = true && false
```

---

## 字符串类型

| 类型 | 描述 | 默认值 | 示例 |
|------|------|--------|------|
| `string` | 文本数据 | `""` (空字符串) | `let name: string = "ArkTS"` |

```typescript
// 单行字符串
let stringDoubleQuotes: string = "Hello, ArkTS!"
let stringSingleQuotes: string = 'Single quotes also work'

// 多行字符串（模板字面量）
let stringMultiline: string = `Line 1
Line 2
Line 3`

// 转义字符
let stringEscape: string = "Line1\nLine2\tTabbed\"Quote\\Backslash"

// 模板字符串（带插值）
let name: string = "World"
let stringTemplate: string = `Hello, ${name}!`
let stringTemplateExpr: string = `1 + 2 = ${1 + 2}`
```

---

## 字符类型（实验性）

| 类型 | 描述 | 范围 | 状态 |
|------|------|------|------|
| `char` | 32 位 Unicode 码点 | U+0000 到 U+10FFFF | 实验性 |

### ⚠️ 重要：字符字面量语法

**字符字面量必须使用 `c'...'` 语法**，不能使用普通字符串字面量 `'...'`。

```typescript
// ✅ 正确
let ch: char = c'A'

// ❌ 错误 - 编译错误
let ch: char = 'A'
```

### 字符类型特点

- **32 位 Unicode 码点**：支持所有 Unicode 字符
- **类类型**：`char` 是类类型，是 `Object` 的子类型
- **不支持关系运算符**：不能使用 `<`, `>`, `<=`, `>=`
- **只支持相等运算符**：`==`, `===`, `!=`, `!==`

```typescript
// 基本字符
let charA: char = c'A'
let charChinese: char = c'中'

// 转义字符
let charNewline: char = c'\n'
let charTab: char = c'\t'
let charBackslash: char = c'\\'
let charNull: char = c'\0'

// 十六进制转义
let charHex7F: char = c'\x7F'

// Unicode 转义
let charUnicode0041: char = c'\u0041'  // 字母 A
```

---

## 特殊类型

### void

**用途**：表示函数没有返回值

```typescript
function voidFunction(): void {
    console.log("This function returns void")
}

function doNothing(): void {
    // 无返回值
}
```

---

### null

**用途**：表示空引用，通常与联合类型一起使用表示可空类型

```typescript
let nullableString: string | null = null
let nullableNumber: number | null = null
nullableString = "now has value"
```

---

### undefined

**用途**：表示未定义的值，通常与联合类型一起使用表示可选类型

```typescript
let optionalString: string | undefined = undefined
let optionalNumber: number | undefined = undefined
optionalString = "now defined"
```

---

### never

**用途**：底层类型，用于永不返回的函数

```typescript
function neverFunction(message: string): never {
    throw new Error(message)
}

function infiniteLoop(): never {
    while (true) {
        // 无限循环，永不返回
    }
}

function assertNever(value: never): never {
    throw new Error(`Unexpected value: ${value}`)
}
```

---

### ⚠️ 不支持的类型：any 和 unknown

**ArkTS 不支持 `any` 和 `unknown` 类型**，以下代码会导致编译错误：

```typescript
// ❌ 错误：any 不支持
let anyValue: any = 42

// ❌ 错误：unknown 不支持
let unknownValue: unknown = 42
```

必须使用具体类型替代：

```typescript
// ✅ 正确：使用具体类型
let value: number = 42
let text: string = "hello"
```

---

## 用户定义类型

### 类类型 (class)

```typescript
class Person {
  private name: string
  public age: number

  constructor(name: string, age: number) {
    this.name = name
    this.age = age
  }

  public introduce(): string {
    return `I'm ${this.name}, ${this.age} years old`
  }
}

let person: Person = new Person("Alice", 30)
```

---

### 接口类型 (interface)

```typescript
interface Drawable {
  draw(): void
}

interface Point {
  x: number
  y: number
  readonly name: string
}

class Circle implements Drawable {
  public draw(): void {
    console.log("Drawing circle")
  }
}
```

---

### 枚举类型 (enum)

```typescript
enum Color {
  Red,
  Green,
  Blue
}

let color: Color = Color.Red

// 带初始值的枚举
enum Status {
  Active = 1,
  Inactive = 2,
  Pending = 3
}
```

---

### 类型别名 (type)

```typescript
// 简单别名
type ID = number
type Name = string

// 复杂类型别名
type Point = {
  x: number
  y: number
}

// 函数类型别名
type Callback = (error: Error | null, data: string) => void

// 联合类型别名
type StringOrNumber = string | number
```

---

## 复合类型

### 数组类型

#### 动态数组 (Array<T>)

```typescript
// 两种语法等价
let numbers: number[] = [1, 2, 3]
let strings: Array<string> = ["a", "b", "c"]

// 可变长度
numbers.push(4)
numbers.push(5)

// 访问元素
let first: number = numbers[0]
let length: number = numbers.length
```

#### 固定大小数组 (FixedArray<T>) - 实验性

**特点**：
- 固定长度：运行时设置一次，不能更改
- 更好的性能：相比可变数组优化
- 无方法：不像 `Array<T>`，FixedArray 没有 push、pop 等方法
- 类型不兼容：`FixedArray<T>` 和 `Array<T>` 不兼容

```typescript
let chars: FixedArray<string> = ['a', 'b', 'c']
let nums: FixedArray<number> = [1, 2, 3]

// 访问元素
chars[0] = 'x'  // OK: 修改元素
let len = chars.length  // OK: 获取长度

// ❌ 错误：FixedArray 没有方法
// chars.push('d')
```

**FixedArray 构造方法**：

```typescript
// 使用默认值
let a = new FixedArray<number>(3)        // [0.0, 0.0, 0.0]

// 填充指定值
let b = new FixedArray<string>(3, "a")   // ["a", "a", "a"]

// 使用函数生成
let c = new FixedArray<int>(3, (inx: int) => 3 - inx)  // [3, 2, 1]
```

⚠️ **重要**：`FixedArray<T>` 和 `Array<T>` 是不兼容的类型

```typescript
function foo(a: FixedArray<number>, b: Array<number>) {
  a = b  // ERROR: 不能将 Array 赋值给 FixedArray
  b = a  // ERROR: 不能将 FixedArray 赋值给 Array
}
```

---

#### 只读数组 (readonly T[])

```typescript
function sum(arr: readonly number[]): number {
  console.log(arr[0])   // OK: 读取
  // arr[0] = 5         // ERROR: 不能修改
  return 0
}

let numbers: number[] = [1, 2, 3]
sum(numbers)  // OK: number[] 可赋值给 readonly number[]
```

---

### 元组类型

```表示固定长度、固定类型的数组

```typescript
// 二元组
let point: [number, number] = [10, 20]

// 三元组
let color: [number, number, number] = [255, 128, 0]

// 混合类型元组
let mixed: [string, number, boolean] = ["hello", 42, true]

// 访问元素
let x: number = point[0]
let y: number = point[1]
```

---

### 联合类型 (Union Types)

使用 `|` 组合多个类型

```typescript
// 基本联合类型
let value: number | string
value = 42         // OK
value = "hello"    // OK

// 联合类型函数
function process(value: number | string): void {
  if (typeof value === "number") {
    console.log(value.toFixed(2))
  } else {
    console.log(value.toUpperCase())
  }
}

// 联合类型归一化
type T = number | int        // 归一化为: number
type U = string | string     // 归一化为: string
```

---

### 交集类型 (Intersection Types)

使用 `&` 组合多个类型

```typescript
type Named = {
  name: string
}

type Aged = {
  age: number
}

type Person = Named & Aged

let person: Person = {
  name: "Alice",
  age: 30
}

// 与接口结合
interface HasId {
  id: number
}

interface HasName {
  name: string
}

type WithIdAndName = HasId & HasName
```

---

## 标准库类型

### Map<K, V>

键值对集合

```typescript
let map: Map<string, number> = new Map<string>()

map.set("one", 1)
map.set("two", 2)

let value: number | undefined = map.get("one")
let hasKey: boolean = map.has("two")
let size: number = map.size

// 遍历
for (let [key, val] of map.entries()) {
  console.log(`${key}: ${val}`)
}
```

---

### Set<T>

唯一值集合

```typescript
let set: Set<number> = new Set<number>()

set.add(1)
set.add(2)
set.add(1)  // 重复值被忽略

let hasValue: boolean = set.has(1)
let size: number = set.size

set.delete(2)
set.clear()
```

---

### Date

日期时间类型

```typescript
// 当前时间
let now: Date = new Date()

// 从时间戳创建
let timestamp: Date = new Date(1234567890)

// 从日期字符串创建
let fromString: Date = new Date("2024-01-01")

// 指定日期时间
let specific: Date = new Date(2024, 0, 1, 12, 30, 0)

// 获取/设置
let time: number = now.getTime()
now.setDate(15)
```

---

### Promise<T>

异步操作结果

```typescript
function fetchData(): Promise<string> {
  return new Promise<string>((resolve, reject) => {
    // 异步操作
    resolve("data")
  })
}

async function useData(): Promise<void> {
  let data: string = await fetchData()
  console.log(data)
}
```

---

## 类型转换

### 隐式转换

#### 数值类型扩展（Widening）

较小的数值类型可以自动扩展到较大的类型：

```typescript
let b: byte = 1
let s: short = b      // byte → short
let i: int = s        // short → int
let l: long = i       // int → long
let d: double = l     // long → double
```

**隐式转换表**：

| 从 | 可转换为 |
|------|---------|
| `byte` | `short`, `int`, `long`, `float`, `double` |
| `short` | `int`, `long`, `float`, `double` |
| `int` | `long`, `float`, `double` |
| `long` | `float`, `double` |
| `float` | `double` |

---

### 显式转换

#### 数值类型转换

使用标准库方法进行显式转换：

```typescript
let d: double = 3.14
let i: int = d.toInt()      // double → int

let l: long = 123456789
let s: short = l.toShort()  // long → short
```

**转换规则**：
- 浮点数到整数：向零取整
- NaN → 0
- Infinity → 最大/最小可表示值
- 大整数到小整数：截断位

---

### 字符串转换

在字符串拼接上下文中自动转换：

```typescript
console.log("Value: " + 42)        // "Value: 42"
console.log("Value: " + true)      // "Value: true"
console.log("Value: " + null)      // "Value: null"
```

---

### 禁止的转换

某些转换**不允许**，会导致编译错误：

```typescript
// ❌ 没有隐式窄化转换
let i: int = 100
let b: byte = i  // ERROR: int → byte 不允许

// ❌ 没有用户定义类型转换
class A {}
class B {}
let a: A = new A()
let b: B = a  // ERROR: 不同类型
```

---

## 类型关系

### 子类型关系

```typescript
// int 是 number 的子类型
let num: number = 42    // OK: int 是 number 的子类型
let intVal: int = num   // ERROR: 需要显式转换
```

### 可赋值性

类型 `S` 可赋值给类型 `T`，如果：
1. `S` 是 `T` 的子类型，或
2. `S` 可以隐式转换为 `T`，或
3. 两者都是引用类型且 `S` 实现 `T`

```typescript
let num: number = 42       // OK: int 是 number 的子类型
let obj: Object = "string"  // OK: string 是 Object 的子类型
```

---

## 类型推断

### 从初始化器推断

```typescript
let x = 42              // 推断为: int
let y = 3.14            // 推断为: double
let s = "hello"         // 推断为: string
let flag = true         // 推断为: boolean
```

### 字面量类型扩展

```typescript
const a = 1             // 类型: 1 (字面量类型)
let b = 2               // 类型: int (从字面量扩展)
```

---

## 默认值

| 类型 | 默认值 |
|------|--------|
| 数值类型 (`byte`, `short`, `int`, `long`, `float`, `double`, `number`) | `0` |
| `bigint` | `0n` |
| `boolean` | `false` |
| `string` | `""` (空字符串) |
| `char` | `c'\0'` |
| 类/接口 | `null` |

**没有显式初始化器的变量使用默认值**：

```typescript
let x: int                // 初始化为 0
let s: string             // 初始化为 ""
let obj: MyClass | null   // 初始化为 null
```

---

## 类型总结速查表

### 按用途分类

| 用途 | 类型 |
|------|------|
| **整数** | `byte`, `short`, `int`, `long`, `bigint` |
| **浮点数** | `float`, `double`, `number` |
| **布尔** | `boolean` |
| **文本** | `string`, `char` |
| **空值** | `null`, `undefined` |
| **函数** | 函数类型, `void`, `never` |
| **集合** | `Array<T>`, `FixedArray<T>`, `Map<K,V>`, `Set<T>` |
| **结构** | `class`, `interface`, `enum`, `type` |
| **组合** | `T \| U`, `T & U`, `[T1, T2, ...]` |
| **特殊** | `any`, `unknown` |

### 按状态分类

| 状态 | 类型 |
|------|------|
| **稳定** | `byte`, `short`, `int`, `long`, `float`, `double`, `number`, `bigint`, `boolean`, `string`, `void`, `null`, `undefined`, `never`, `any`, `unknown`, `Array<T>`, `Map<K,V>`, `Set<T>`, `Date`, `Promise<T>` |
| **实验性** | `char`, `FixedArray<T>` |

---

## 重要注意事项

### 1. ArkTS 是独立静态语言

- ArkTS **不是** TypeScript 的超集
- 不要假设 TypeScript 的特性在 ArkTS 中都支持
- 以 ArkTS 官方规范为准

### 2. 静态类型强制执行

- 所有变量必须有明确的类型
- 类型推断必须能确定具体类型
- 禁止使用 `any`（除非特殊情况）

### 3. 字符类型特殊语法

- 字符字面量必须使用 `c'...'` 语法
- 不能使用普通字符串字面量 `'A'`

### 4. 数值语义

- ArkTS 整数除法：`1 / 2` = `0`（整数除法）
- TypeScript 浮点除法：`1 / 2` = `0.5`（浮点除法）

### 5. 类型安全

- 显式类型转换需要使用标准库方法
- 隐式窄化转换不允许
- 所有类型转换都是类型安全的

---

## 完整类型层次图

```
any (顶层类型)
├── unknown
│   ├── Object
│   │   ├── class
│   │   ├── interface
│   │   ├── Array<T>
│   │   ├── Map<K,V>
│   │   ├── Set<T>
│   │   ├── Date
│   │   ├── Promise<T>
│   │   └── char (实验性)
│   └── string
├── number
│   ├── double
│   │   └── float
│   └── bigint
│       ├── long
│       ├── int
│       ├── short
│       └── byte
├── boolean
├── void
├── null
├── undefined
└── never (底层类型)
```

---

## 参考资料

- **ArkTS 语言规范**：[spec/](spec/)
-**TypeScript 迁移指南**：[cookbook/](cookbook/)
- **原始规范文档**：`D:\arkcompiler\runtime_core\static_core\plugins\ets\doc\spec\`
- **原始 Cookbook**：`D:\arkcompiler\runtime_core\static_core\plugins\ets\doc\cookbook\`
