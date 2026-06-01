# ArkTS静态类型全集测试因子

本文档按 ArkTS 静态语言规范整理“什么可以作为类型声明”的测试因子集合，后续可与函数参数类型、函数返回类型、class field 类型、interface property 类型、type alias、泛型实参、数组元素类型、tuple 元素类型等场景组合使用。

## 规范依据

- `spec/types.md`：类型分类、预定义类型、用户自定义类型、array、tuple、function、union、keyof、nullish、utility type。
- `spec/generics.md`：类型参数、泛型类型、泛型实例化、类型参数约束。
- `spec/experimental.md`：function type with receiver、ValueArray 等实验特性。

## 1. 基础预定义类型

```ts
byte
short
int
long
float
double
number
boolean
char
string
bigint
```

兼容别名可作为补充测试因子，但建议主用小写主名称：

```ts
Byte
Short
Int
Long
Float
Double
Number
Boolean
Char
String
BigInt
```

说明：`number` 在规范中是 `double` 的 alias。

## 2. 特殊预定义类型

```ts
Any
Object
never
void
undefined
null
Function
Tuple
```

说明：

- `Any` 是所有类型的超类型，也是 nullish type。
- `Object` 是多数非 nullish 类型的超类型，但不包含 `null`、`undefined`、nullish union、type parameter 等。
- `void` 和 `undefined` 在规范中指同一类型。
- `Function` 是所有 function type 的直接超接口，但 `Function` 类型变量不能直接调用。
- `Tuple` 是所有 tuple type 的抽象超类。

## 3. 用户自定义命名类型

```ts
class C {}
interface I {}
enum E { A, B }
type Alias = int
```

可作为类型因子：

```ts
C
I
E
Alias
```

泛型命名类型：

```ts
class Box<T> {}
interface Container<T> {}
type Pair<T, U> = [T, U]
```

可作为类型因子：

```ts
Box<int>
Container<string>
Pair<int, string>
```

命名空间限定类型：

```ts
namespace N {
  export class C {}
  export interface I {}
  export enum E { A }
  export type T = int
}

let a: N.C
let b: N.I
let c: N.E
let d: N.T
```

## 4. 类型参数

泛型声明中的类型参数本身可以作为类型：

```ts
function foo<T>(p: T): T {
  return p
}

class Box<T> {
  field: T
}
```

带约束类型参数：

```ts
function foo<T extends Object>(p: T): T {
  return p
}
```

测试因子：

```ts
T
S extends T
T extends Object
T extends A | B
T extends keyof C
```

## 5. 数组类型

Resizable array：

```ts
int[]
string[]
Object[]
Array<int>
Array<string>
Array<Object>
```

`T[]` 和 `Array<T>` 在规范中是相同类型。

Readonly array：

```ts
readonly int[]
ReadonlyArray<int>
```

Fixed-size array：

```ts
FixedArray<int>
FixedArray<string>
```

实验/实现相关数组：

```ts
ValueArray<int>
```

建议将 `ValueArray<T>` 归入 experimental 测试因子，不和普通数组混为基础正向预期。

## 6. Tuple类型

普通 tuple：

```ts
[]
[int]
[int, string]
[int, string, boolean]
```

readonly tuple：

```ts
readonly [int]
readonly [int, string]
```

包含复杂元素：

```ts
[int[]]
[[int, string]]
[(p: int) => string]
[A | B, string]
```

注意：任意 tuple type 都是 `Tuple` 的子类型；更长 tuple 也可能是更短 tuple 的子类型，例如 `[int, string] <: [int]`，前提是前缀元素类型匹配。

## 7. Function Type

普通函数类型：

```ts
() => void
() => int
(p: int) => string
(p: int, q: string) => boolean
```

可选参数：

```ts
(p?: int) => void
(p?: int, q?: string) => void
```

rest 参数：

```ts
(...args: int[]) => void
(p: int, ...rest: string[]) => void
```

泛型函数类型：

```ts
<T>(p: T) => T
<T extends Object>(p: T) => string
```

函数类型作为参数/返回值：

```ts
(cb: (p: int) => string) => void
() => (p: int) => string
```

union 中 function type 要加括号：

```ts
string | (() => int)
```

非法示例：

```ts
string | () => int
```

## 8. Function Type with Receiver

该能力属于 experimental 相关因子：

```ts
(this: C) => void
(this: C, p: int) => string
<T>(this: C, p: T) => T
```

建议放入 experimental 分组，不要和基础 function type 混为同一预期。

## 9. Union类型

普通 union：

```ts
int | string
A | B
I | C
string | E
```

多成员 union：

```ts
A | B | C
int | string | boolean
```

带数组/function/tuple 的 union：

```ts
int[] | string[]
[int, string] | string
(() => int) | string
```

nullish union：

```ts
T | undefined
T | null
T | undefined | null
```

示例：

```ts
string | undefined
Object | null
A | null | undefined
```

注意：nullish type 不兼容 `Object`，例如 `A | undefined` 不能直接赋给 `Object`。

## 10. Literal类型

ArkTS 规范支持的 literal type：

```ts
"abc"
null
undefined
```

示例：

```ts
let a: "ok" = "ok"
let b: null = null
let c: undefined = undefined
```

可扩展测试：

```ts
"field"
"method"
"red" | "green"
```

不建议将 TypeScript 的数字字面量类型、boolean 字面量类型作为 ArkTS 静态规范正向因子：

```ts
1
true
false
```

## 11. keyof类型

`keyof` 只能用于 class 或 interface 类型引用：

```ts
class C {
  field: int = 0
  method(): void {}
}

type K = keyof C
```

测试因子：

```ts
keyof C
keyof I
keyof EmptyClass
```

`keyof EmptyClass` 等价于 `never`。

非法因子：

```ts
keyof int
keyof string
keyof (A | B)
```

## 12. Utility Types

规范列出的 utility type：

```ts
Awaited<T>
NonNullable<T>
Partial<T>
Required<T>
Readonly<T>
Record<K, V>
ReturnType<T>
```

建议因子：

```ts
Awaited<Promise<string>>
Awaited<Promise<Promise<int>>>
Awaited<boolean | Promise<int>>

NonNullable<string | undefined>
NonNullable<Object | null | undefined>
NonNullable<Any>

Partial<I>
Partial<C>

Required<I>
Required<C>

Readonly<I>
Readonly<C>

Record<string, int>
Record<number, string>
Record<"a" | "b", int>
Record<string | number, Object>

ReturnType<() => int>
ReturnType<(p: string) => boolean>
ReturnType<Function>
ReturnType<never>
```

限制类负向因子：

```ts
Partial<int>
Required<string>
Readonly<boolean>
Record<boolean, Object>
ReturnType<string>
```

## 13. 括号类型

括号本身不是新类型，但可以改变组合结构，必须作为测试因子：

```ts
(A | B)[]
A | B[]
(A | B) | undefined
(() => int) | undefined
() => int | undefined
```

尤其是数组、函数、union 混合时必须覆盖。

## 14. readonly类型前缀

`readonly` 主要用于 array 和 tuple：

```ts
readonly int[]
readonly [int, string]
```

不要泛化成：

```ts
readonly C
readonly string
```

## 15. 测试因子编号表

```text
T001 byte
T002 short
T003 int
T004 long
T005 float
T006 double
T007 number
T008 boolean
T009 char
T010 string
T011 bigint
T012 Any
T013 Object
T014 never
T015 void
T016 undefined
T017 null
T018 Function
T019 Tuple
T020 class type
T021 interface type
T022 enum type
T023 type alias
T024 type parameter
T025 generic class instantiation
T026 generic interface instantiation
T027 array T[]
T028 array Array<T>
T029 readonly array
T030 FixedArray<T>
T031 ValueArray<T> experimental
T032 tuple []
T033 tuple [T]
T034 tuple [T, U]
T035 readonly tuple
T036 function type
T037 generic function type
T038 function type with optional params
T039 function type with rest params
T040 function type returning function
T041 function type with receiver experimental
T042 union type
T043 nullish union T | undefined
T044 nullish union T | null
T045 nullish union T | null | undefined
T046 string literal type
T047 keyof class
T048 keyof interface
T049 Awaited<T>
T050 NonNullable<T>
T051 Partial<T>
T052 Required<T>
T053 Readonly<T>
T054 Record<K, V>
T055 ReturnType<T>
T056 parenthesized type
T057 qualified type N.C
```

## 16. 不建议纳入ArkTS静态规范正向全集的类型

```ts
any
unknown
symbol
object
{ a: int }
1
true
false
Class.of
```

说明：

- `any` 不等于 ArkTS `Any`，规范使用 `Any`。
- `unknown`、`symbol` 当前 spec 类型全集未列出。
- `object` 只是 `Object` alias，可作为兼容别名因子，不作为主因子。
- `{ a: int }` 属于 TypeScript object type literal 风格，当前 spec 未将其列为类型声明形式。
- 数字字面量类型、boolean 字面量类型未列入 ArkTS literal types。
- `Class.of` 不是类型声明因子，也不是当前 spec 中定义的类型形式。

## 17. 后续组合建议

建议将 `T001` 到 `T057` 作为主测试因子集合，再与以下场景做笛卡尔积或抽样组合：

- 函数参数类型。
- 函数返回类型。
- lambda 参数和返回类型。
- class instance field 类型。
- class static field 类型。
- interface property 类型。
- interface method 参数和返回类型。
- type alias 右侧类型。
- generic type argument。
- array element type。
- tuple element type。
- union member type。
- `as` cast target type。
- `instanceof` target type。
- `keyof` operand type。
- utility type operand type。

组合时需要给每个类型因子标注适用范围。例如：

- `void` 适合函数返回值、泛型实参、变量声明，但在部分表达式位置需要单独确认。
- `never` 适合返回类型、变量类型、参数类型，但无实例。
- `Partial<T>`、`Required<T>`、`Readonly<T>` 的 `T` 必须是 class 或 interface 类型。
- `Function` 可接收 function value，但不能直接调用。
- `function type with receiver`、`ValueArray<T>` 建议归入 experimental 分组。
