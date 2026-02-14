# ArkTS 静态语言数据类型完整参考

## 目录

1. [类型分类](#类型分类)
2. [预定义类型](#预定义类型)
3. [特殊类型](#特殊类型)
4. [用户定义类型](#用户定义类型)
5. [复合类型](#复合类型)
6. [标准库类型](#标准库类型)
7. [类型转换](#类型转换)
8. [类型关系](#类型关系)
9. [类型推断](#类型推断)
10. [默认值](#默认值)

---

## 类型分类

ArkTS 类型系统分为以下几类：

| 分类 | 说明 | 示例 |
|------|------|------|
| **预定义类型** | 语言内置的基本类型 | `number`, `string`, `boolean` |
| **特殊类型** | 具有特殊用途的类型 | `void`, `null`, `never` |
| **用户定义类型** | 开发者自定义的类型 | `class`, `interface`, `enum` |
| **复合类型** | 由其他类型组合而成 | `Array<T>`, `T \| U`, `T & U` |
| **标准库类型** | 标准库提供的类型 | `Map<K,V>`, `Set<T>`, `Date` |

---

## 预定义类型

### 数值类型

| 类型 | 描述 | 大小 | 范围 | 示例 |
|------|------|------|------|------|
| `byte` | 8 位有符号整数 | 8 bits | -128 到 127 | `let b: byte = 42` |
| `short` | 16 位有符号整数 | 16 bits | -32,768 到 32,767 | `let s: short = 1000` |
| `int` | 32 位有符号整数 | 32 bits | -2³¹ 到 2³¹-1 | `let i: int = 100000` |
| `long` | 64 位有符号整数 | 64 bits | -2⁶³ 到 2⁶³-1 | `let l: long = 9000000000` |
| `float` | 32 位浮点数 | 32 bits | IEEE 754 | `let f: float = 3.14f` |
| `double` | 64 位浮点数 | 64 bits | IEEE 754 | `let d: double = 3.14159` |
| `number` | `double` 的别名 | 64 bits | IEEE 754 | `let n: number = 3.14` |
| `bigint` | 任意精度整数 | 无限制 | N/A | `let big: bigint = 9007199254740993n` |

#### 数值类型特点

**整数字面量默认类型**：
- 如果值适合 `int`，默认为 `int`
- 如果值超出 `int` 范围，需要 `long`

```typescript
let a: int = 42              // OK
let b: int = 0x7FFF_FFFF     // OK (max int)
let c: long = 0x8000_0000    // 需要 long
```

**浮点数字面量**：
- `double` 类型：使用普通小数语法
- `float` 类型：需要 `f` 后缀

```typescript
let pi: double = 3.14159     // double
let e: float = 2.718f        // float
```

---

### 布尔类型

| 类型 | 描述 | 可能值 | 示例 |
|------|------|--------|------|
| `boolean` | 布尔值 | `true`, `false` | `let flag: boolean = true` |

```typescript
let isTrue: boolean = true
let isFalse: boolean = false

// 布尔运算
let and: boolean = true && false   // false
let or: boolean = true || false    // true
let not: boolean = !true            // false
```

---

### 字符串类型

| 类型 | 描述 | 示例 |
|------|------|------|
| `string` | 文本数据 | `let name: string = "ArkTS"` |

```typescript
// 单行字符串
let name: string = "ArkTS"

// 多行字符串
let multiline: string = `Line 1
Line 2
Line 3`

// 字符串拼接
let greeting: string = "Hello, " + "World"

// 模板字符串
let age: number = 30
let message: string = `I'm ${age} years old`
```

---

### 字符类型（实验性）

| 类型 | 描述 | 范围 | 状态 |
|------|------|------|------|
| `char` | 32 位 Unicode 码点 | U+0000 到 U+10FFFF | 实验性 |

#### ⚠️ 重要：字符字面量语法

**字符字面量必须使用 `c'...'` 语法**，不能使用普通字符串字面量。

```typescript
// ✅ 正确
let ch: char = c'A'

// ❌ 错误 - 编译错误
let ch: char = 'A'
```

#### 字符类型特点

- **32 位 Unicode 码点**：支持所有 Unicode 字符
- **类类型**：`char` 是类类型，是 `Object` 的子类型
- **不支持关系运算符**：不能使用 `<`, `>`, `<=`, `>=`
- **只支持相等运算符**：`==`, `===`, `!=`, `!==`

```typescript
// 字符字面量
let letter: char = c'A'
let newline: char = c'\n'
let tab: char = c'\t'
let hex: char = c'\x7F'
let unicode: char = c'\u0000'

// 使用构造函数
let a_char = new char
a_char = c'B'

// 相等比较
let a: char = c'a'
let b: char = c'a'
console.log(a == b)   // true
console.log(a === b)  // true

// ❌ 错误：不支持关系运算符
// a < b  // 编译错误

// ❌ 错误：不能与 number 比较
let x: number = 1
// a == x  // 编译错误
```

---

## 特殊类型

### void

**用途**：表示函数没有返回值

```typescript
function log(message: string): void {
  console.log(message)
}

function process(): void {
  // 不返回任何值
}
```

---

### null

**用途**：表示空引用

```typescript
let nullable: string | null = null

// 可空类型
function getName(): string | null {
  return null
}

let name: string | null = getName()
if (name !== null) {
  console.log(name)  // 使用 name
}
```

---

### undefined

**用途**：表示未定义的值

```typescript
let optional: string | undefined = undefined

// 可选属性
interface Config {
  required: string
  optional?: number  // 相当于 number | undefined
}
```

---

### any

**用途**：顶层类型，可以持有任何值

⚠️ **不推荐使用**：`any` 会绕过类型检查，应避免使用

```typescript
let data: any = 42
data = "hello"
data = { x: 1 }

// ⚠️ 避免使用 any
function process(value: any): void {
  // 没有类型安全
}
```

---

### unknown

**用途**：类型安全的 `any` 替代品

```typescript
function process(value: unknown): void {
  // 类型收窄
  if (typeof value === "string") {
    console.log(value.toUpperCase())  // value 在这里是 string
  } else if (typeof value === "number") {
    console.log(value.toFixed(2))     // value 在这里是 number
  }
}
```

---

### never

**用途**：底层类型，用于永不返回的函数

```typescript
function throwError(message: string): never {
  throw new Error(message)
}

function infiniteLoop(): never {
  while (true) {
    // 永不退出
  }
}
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
