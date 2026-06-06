# ArkTS 表达式测试设计文档

## 文档概述

本文档基于 ArkTS 语言规范第7章（表达式）设计全面的测试用例，覆盖所有表达式特性，包括正向测试和负向测试。

---

## 1. 运算符优先级与结合性测试

### 1.1 正向测试

#### 测试点1.1.1：基本优先级验证
**测试目标**：验证不同运算符优先级的正确性
```typescript
// 乘法优先于加法
let a = 2 + 3 * 4  // 期望: 14

// 括号改变优先级
let b = (2 + 3) * 4  // 期望: 20

// 关系运算符优先级
let c = 1 < 2 && 3 < 4  // 期望: true

// 赋值运算符右结合
let d: number, e: number
e = d = 5  // 期望: d=5, e=5

// 指数运算符右结合
let f = 2 ** 3 ** 2  // 期望: 512 (2 ** (3 ** 2))
```

#### 测试点1.1.2：结合性验证
**测试目标**：验证运算符的结合性
```typescript
// 左结合运算符
let a = 10 - 3 - 2  // 期望: 5 ((10 - 3) - 2)
let b = 100 / 10 / 2  // 期望: 5 ((100 / 10) / 2)

// 右结合运算符
let x: number, y: number, z: number
x = y = z = 10  // 期望: x=10, y=10, z=10

// 三元运算符右结合
let c = false ? 1 : true ? 2 : 3  // 期望: 2
```

#### 测试点1.1.3：复杂表达式
**测试目标**：验证复杂表达式的正确求值
```typescript
let result = 1 + 2 * 3 > 5 && 10 / 2 == 5 || false
// 期望: ((1 + (2 * 3)) > 5) && ((10 / 2) == 5) || false
// = (7 > 5) && (5 == 5) || false
// = true && true || false
// = true

let shift = 1 << 2 + 1  // 期望: 8 (1 << (2 + 1))
let bitwise = 5 & 3 | 2  // 期望: 3 ((5 & 3) | 2)
```

### 1.2 负向测试

#### 测试点1.2.1：括号不匹配
```typescript
let a = (2 + 3  // 编译错误: 括号不匹配
let b = 2 + 3)  // 编译错误: 括号不匹配
let c = ((2 + 3)  // 编译错误: 括号不匹配
```

#### 测试点1.2.2：运算符连续使用
```typescript
let a = 5 + * 3  // 编译错误: 运算符使用错误
let b = 10 / / 2  // 编译错误: 运算符使用错误
```

---

## 2. 表达式求值顺序测试

### 2.1 正向测试

#### 测试点2.1.1：二元运算符求值顺序
**测试目标**：验证二元运算符从左到右求值
```typescript
let order: string[] = []
function track(s: string): number {
  order.push(s)
  return 1
}

let result = track("left") + track("right")
// 期望: order = ["left", "right"]
```

#### 测试点2.1.2：三元运算符求值顺序
**测试目标**：验证三元运算符条件优先求值
```typescript
let order: string[] = []
function track(s: string): number {
  order.push(s)
  return 1
}

let result1 = track("cond") ? track("true") : track("false")
// 当条件为真: order = ["cond", "true"]

order = []
let result2 = track("cond") * 0 ? track("true") : track("false")
// 当条件为假: order = ["cond", "false"]
```

#### 测试点2.1.3：条件与/或表达式短路求值
**测试目标**：验证短路求值
```typescript
let evaluated = false
let result1 = true || (evaluated = true)
// 期望: result1=true, evaluated=false (短路)

evaluated = false
let result2 = false && (evaluated = true)
// 期望: result2=false, evaluated=false (短路)

evaluated = false
let result3 = false || (evaluated = true)
// 期望: result3=true, evaluated=true

evaluated = false
let result4 = true && (evaluated = true)
// 期望: result4=true, evaluated=true
```

#### 测试点2.1.4：赋值运算符求值顺序
**测试目标**：验证赋值从左到右求值后从右到左赋值
```typescript
class A {
  tag: string = ""
  constructor(s: string) { this.tag = s }
}

function f(s: string): A {
  return new A(s)
}

let result = f("left").tag = f("middle").tag = f("right").tag
// 期望执行顺序:
// 1. 从左到右求值: left, middle, right
// 2. 从右到左赋值: right->middle, middle->left
// 结果: result = "right"
```

### 2.2 负向测试

#### 测试点2.2.1：表达式求值异常传播
**测试目标**：验证表达式异常时后续不执行
```typescript
function throwError(): number {
  throw new Error("test error")
}

let executed = false
try {
  let result = throwError() + (executed = true)
} catch (e) {
  // 期望: executed = false
}
```

---

## 3. 字面量测试

### 3.1 正向测试

#### 测试点3.1.1：数值字面量
```typescript
// 整数
let int1: int = 42
let int2: int = 0
let int3: int = -100

// 浮点数
let float1: float = 3.14
let float2: number = 2.5e10
let float3: double = 1.5e-3

// 十六进制
let hex: int = 0xFF

// 二进制
let bin: int = 0b1010

// 八进制
let oct: int = 0o755
```

#### 测试点3.1.2：字符串字面量
```typescript
let str1: string = "hello"
let str2: string = 'world'
let template = `value: ${42}`  // 模板字符串
```

#### 测试点3.1.3：布尔字面量
```typescript
let b1: boolean = true
let b2: boolean = false
```

#### 测试点3.1.4：null和undefined字面量
```typescript
let n: null = null
let u: undefined = undefined
```

### 3.2 负向测试

#### 测试点3.2.1：数值字面量错误格式
```typescript
let a = 123abc  // 编译错误: 非法数值字面量
let b = 0b102   // 编译错误: 非法二进制
let c = 0o89    // 编译错误: 非法八进制
```

#### 测试点3.2.2：超出类型范围
```typescript
let a: byte = 300  // 编译错误: 超出byte范围(0-255)
let b: int = 99999999999999999999n  // 类型不匹配
```

---

## 4. 数组字面量测试

### 4.1 正向测试

#### 测试点4.1.1：基本数组创建
```typescript
let arr1: number[] = [1, 2, 3]
let arr2: string[] = ["a", "b", "c"]
let arr3: boolean[] = [true, false]

// 尾随逗号
let arr4: number[] = [1, 2, 3,]  // OK
```

#### 测试点4.1.2：类型推断
```typescript
// 从元素推断
let a = [1, 2, 3]  // 类型: int[]
let b = [1, 2.5, 3]  // 类型: number[]
let c = ["a", 1, true]  // 类型: (string | number | boolean)[]
```

#### 测试点4.1.3：上下文类型推断
```typescript
// 变量声明
let a: number[] = [1, 2, 3]

// 赋值
let b: number[]
b = [4, 5, 6]

// 函数参数
function foo(x: number[]): void {}
foo([1, 2, 3])

// 返回值
function bar(): string[] {
  return ["a", "b"]
}
```

#### 测试点4.1.4：多维数组
```typescript
let matrix: number[][] = [
  [1, 2],
  [3, 4]
]
```

#### 测试点4.1.5：固定大小数组
```typescript
let fixed: FixedArray<int> = [1, 2, 3]
let readonly: readonly number[] = [1, 2, 3]
```

#### 测试点4.1.6：元组类型
```typescript
let tuple: [number, string] = [1, "hello"]
let tuple2: [int, int, string] = [1, 2, "test"]
```

#### 测试点4.1.7：值数组类型
```typescript
let value1: ValueArray<int> = [1, 2]
let value2: ValueArray<double> = [1, 2]
```

#### 测试点4.1.8：联合类型上下文
```typescript
let union1: string[] | [int, int] = [1, 2]  // 推断为 tuple
let union2: (number | string)[] | [(number | string), number] = ["a", 2]
```

### 4.2 负向测试

#### 测试点4.2.1：空数组无上下文
```typescript
let a = []  // 编译错误: 无法推断类型
```

#### 测试点4.2.2：元素类型不匹配
```typescript
let a: number[] = [1, "a"]  // 编译错误: 类型不匹配
let b: string[] = [1, 2]  // 编译错误: 类型不匹配
```

#### 测试点4.2.3：固定数组大小不匹配
```typescript
let a: FixedArray<string, 3> = ["a", "b"]  // 编译错误: 大小不匹配
```

#### 测试点4.2.4：元组类型不匹配
```typescript
let a: [number, string] = ["a", 1]  // 编译错误: 类型位置不匹配
let b: [number, string] = [1]  // 编译错误: 元素数量不匹配
```

#### 测试点4.2.5：值数组类型不匹配
```typescript
let a: ValueArray<int> = [3.14]  // 编译错误: int不能有浮点
```

#### 测试点4.2.6：只读数组赋值给可变数组
```typescript
let readonly_arr: readonly number[] = [1, 2, 3]
let mutable_arr: number[] = readonly_arr  // 编译错误: readonly不可赋给可变
```

#### 测试点4.2.7：无效上下文类型
```typescript
interface SomeI {}
let a = [1, 2] as SomeI  // 编译错误: 不是数组类型
```

---

## 5. 对象字面量测试

### 5.1 正向测试

#### 测试点5.1.1：类类型对象字面量
```typescript
class Person {
  name: string = ""
  age: number = 0
}

let p1: Person = { name: "Alice", age: 25 }
let p2: Person = { name: "Bob", age: 30, }  // 尾随逗号OK

// 省略有默认值的字段
class Point {
  x: number = 0
  y: number = 0
}
let origin: Point = {}  // OK, 使用默认值
```

#### 测试点5.1.2：接口类型对象字面量
```typescript
interface IPoint {
  x: number
  y: number
  optional?: string
}

let p1: IPoint = { x: 1, y: 2 }
let p2: IPoint = { x: 1, y: 2, optional: "test" }
```

#### 测试点5.1.3：联合类型上下文
```typescript
class A { x: number = 0 }
class B { y: string = "" }
let obj: A | number = { x: 1 }  // 推断为A
```

#### 测试点5.1.4：带方法的对象字面量
```typescript
interface ICalculator {
  value: number
  add(x: number): void
}

let calc: ICalculator = {
  value: 0,
  add(x: number): void {
    this.value += x
  }
}
```

#### 测试点5.1.5：对象字面量求值顺序
**测试目标**：验证字段从左到右求值
```typescript
let order: string[] = []
function track(s: string): number {
  order.push(s)
  return 1
}

class Test {
  a: number = 0
  b: number = 0
}

let t: Test = { a: track("first"), b: track("second") }
// 期望: order = ["first", "second"]
```

### 5.2 负向测试

#### 测试点5.2.1：缺少必需字段
```typescript
class Person {
  name: string = ""
  age: number = 0  // 有默认值
}

interface IRequired {
  x: number
  y: number
}

let p1: Person = { name: "Alice" }  // OK, age有默认值
let p2: IRequired = { x: 1 }  // 编译错误: 缺少y
```

#### 测试点5.2.2：多余字段
```typescript
class Point {
  x: number = 0
  y: number = 0
}

let p: Point = { x: 1, y: 2, z: 3 }  // 编译错误: 多余字段z
```

#### 测试点5.2.3：类型不匹配
```typescript
class Point {
  x: number = 0
  y: number = 0
}

let p: Point = { x: "a", y: 2 }  // 编译错误: x类型错误
```

#### 测试点5.2.4：设置readonly字段
```typescript
class ReadOnly {
  readonly x: number = 1
}

let r: ReadOnly = { x: 2 }  // 编译错误: readonly字段不能设置
```

#### 测试点5.2.5：无构造函数
```typescript
class NoDefault {
  constructor(x: number) {}
}

let n: NoDefault = {}  // 编译错误: 没有无参构造函数
```

#### 测试点5.2.6：联合类型多匹配
```typescript
class A { x: number = 0 }
class B { x: number = 0 }

let obj: A | B = { x: 1 }  // 编译错误: 匹配多个类型
```

#### 测试点5.2.7：无上下文的对象字面量
```typescript
let obj = { x: 1, y: 2 }  // 编译错误: 无法推断类型
```

---

## 6. 展开表达式测试

### 6.1 正向测试

#### 测试点6.1.1：数组展开
```typescript
let arr1 = [1, 2, 3]
let arr2 = [...arr1, 4, 5]  // [1, 2, 3, 4, 5]

let arr3 = [0, ...arr1]  // [0, 1, 2, 3]

// 多个展开
let combined = [...arr1, ...arr2]  // [1, 2, 3, 1, 2, 3, 4, 5]
```

#### 测试点6.1.2：元组展开
```typescript
let tuple: [number, string] = [1, "a"]
let expanded = [...tuple, true]  // [1, "a", true]
```

#### 测试点6.1.3：函数参数展开
```typescript
function sum(...nums: number[]): number {
  return nums.reduce((a, b) => a + b, 0)
}

let nums = [1, 2, 3, 4]
let result = sum(...nums)  // 10
```

#### 测试点6.1.4：只读数组展开
```typescript
let readonly_arr: readonly number[] = [1, 2, 3]
let copied = [...readonly_arr]  // OK, 创建新数组
// copied 不是 readonly
```

### 6.2 负向测试

#### 测试点6.2.1：非可迭代对象展开
```typescript
let obj = { x: 1, y: 2 }
let arr = [...obj]  // 编译错误: obj不可迭代
```

#### 测试点6.2.2：展开到非剩余参数
```typescript
function foo(a: number, b: number): void {}
let nums = [1, 2]
foo(...nums)  // 编译错误: 不能展开到非剩余参数
```

---

## 7. 字段访问表达式测试

### 7.1 正向测试

#### 测试点7.1.1：实例字段访问
```typescript
class Person {
  name: string = ""
  age: number = 0
}

let p = new Person()
p.name = "Alice"
let age = p.age
```

#### 测试点7.1.2：静态字段访问
```typescript
class Counter {
  static count: number = 0
}

Counter.count = 10
let c = Counter.count
```

#### 测试点7.1.3：嵌套字段访问
```typescript
class Address {
  city: string = ""
}

class Person {
  address: Address = new Address()
}

let p = new Person()
let city = p.address.city
```

#### 测试点7.1.4：安全访问 ?.
```typescript
class Person {
  name?: string
}

let p: Person | null = null
let name = p?.name  // undefined

let p2 = new Person()
let name2 = p2?.name  // string | undefined
```

#### 测试点7.1.5：访问父类字段
```typescript
class Parent {
  protected value: number = 10
}

class Child extends Parent {
  getValue(): number {
    return this.value
  }
}
```

### 7.2 负向测试

#### 测试点7.2.1：访问私有字段
```typescript
class Private {
  private secret: number = 42
}

let p = new Private()
let s = p.secret  // 编译错误: 私有字段不可访问
```

#### 测试点7.2.2：访问不存在的字段
```typescript
class Point {
  x: number = 0
  y: number = 0
}

let p = new Point()
let z = p.z  // 编译错误: 字段不存在
```

#### 测试点7.2.3：null访问
```typescript
class Person {
  name: string = ""
}

let p: Person | null = null
let name = p.name  // 编译错误: 可能为null
```

#### 测试点7.2.4：readonly字段赋值
```typescript
class ReadOnly {
  readonly x: number = 1
}

let r = new ReadOnly()
r.x = 2  // 编译错误: readonly字段不可赋值
```

---

## 8. 方法调用表达式测试

### 8.1 正向测试

#### 测试点8.1.1：实例方法调用
```typescript
class Calculator {
  add(a: number, b: number): number {
    return a + b
  }
}

let calc = new Calculator()
let result = calc.add(1, 2)
```

#### 测试点8.1.2：静态方法调用
```typescript
class Math {
  static add(a: number, b: number): number {
    return a + b
  }
}

let result = Math.add(1, 2)
```

#### 测试点8.1.3：链式调用
```typescript
class Builder {
  private value: string = ""
  
  add(s: string): Builder {
    this.value += s
    return this
  }
  
  build(): string {
    return this.value
  }
}

let result = new Builder().add("a").add("b").build()
```

#### 测试点8.1.4：安全调用 ?.
```typescript
class Service {
  getData(): string {
    return "data"
  }
}

let s: Service | null = null
let data = s?.getData()  // undefined

let s2 = new Service()
let data2 = s2?.getData()  // string
```

#### 测试点8.1.5：带泛型的方法调用
```typescript
class Container {
  getValue<T>(v: T): T {
    return v
  }
}

let c = new Container()
let num = c.getValue<number>(42)
```

### 8.2 负向测试

#### 测试点8.2.1：访问私有方法
```typescript
class Private {
  private secret(): void {}
}

let p = new Private()
p.secret()  // 编译错误: 私有方法不可访问
```

#### 测试点8.2.2：参数类型不匹配
```typescript
class Service {
  process(s: string): void {}
}

let s = new Service()
s.process(42)  // 编译错误: 参数类型错误
```

#### 测试点8.2.3：参数数量不匹配
```typescript
class Service {
  process(a: number, b: number): void {}
}

let s = new Service()
s.process(1)  // 编译错误: 参数数量不足
s.process(1, 2, 3)  // 编译错误: 参数过多
```

#### 测试点8.2.4：静态方法用实例调用
```typescript
class Static {
  static method(): void {}
}

let s = new Static()
s.method()  // 编译错误: 静态方法应通过类调用
```

---

## 9. 函数调用表达式测试

### 9.1 正向测试

#### 测试点9.1.1：普通函数调用
```typescript
function add(a: number, b: number): number {
  return a + b
}

let result = add(1, 2)
```

#### 测试点9.1.2：函数引用调用
```typescript
function greet(name: string): string {
  return "Hello, " + name
}

let f = greet
let message = f("World")
```

#### 测试点9.1.3：Lambda调用
```typescript
let add = (a: number, b: number): number => a + b
let result = add(1, 2)

// 立即执行
let immediate = ((x: number) => x * 2)(5)  // 10
```

#### 测试点9.1.4：泛型函数调用
```typescript
function identity<T>(v: T): T {
  return v
}

let num = identity<number>(42)
let str = identity<string>("hello")
```

#### 测试点9.1.5：可选参数
```typescript
function greet(name: string, greeting?: string): string {
  return (greeting ?? "Hello") + ", " + name
}

let r1 = greet("Alice")  // "Hello, Alice"
let r2 = greet("Bob", "Hi")  // "Hi, Bob"
```

#### 测试点9.1.6：默认参数
```typescript
function greet(name: string, greeting: string = "Hello"): string {
  return greeting + ", " + name
}

let r1 = greet("Alice")  // "Hello, Alice"
let r2 = greet("Bob", "Hi")  // "Hi, Bob"
```

#### 测试点9.1.7：剩余参数
```typescript
function sum(...nums: number[]): number {
  return nums.reduce((a, b) => a + b, 0)
}

let result = sum(1, 2, 3, 4)  // 10
```

### 9.2 负向测试

#### 测试点9.2.1：参数类型不匹配
```typescript
function process(s: string): void {}
process(42)  // 编译错误: 参数类型错误
```

#### 测试点9.2.2：缺少必需参数
```typescript
function process(a: number, b: number): void {}
process(1)  // 编译错误: 缺少参数b
```

#### 测试点9.2.3：泛型函数缺少类型参数
```typescript
function gen<T>(x: T): T {
  return x
}

let f = gen  // 编译错误: 需要显式类型参数
let ok = gen<number>  // OK
```

#### 测试点9.2.4：重载函数引用
```typescript
function foo(n: number): void
function foo(s: string): void
function foo(x: number | string): void {}

let f = foo  // 编译错误: 重载函数不能作为引用
```

---

## 10. 索引表达式测试

### 10.1 正向测试

#### 测试点10.1.1：数组索引
```typescript
let arr = [1, 2, 3, 4, 5]
let first = arr[0]  // 1
let last = arr[arr.length - 1]  // 5

// 赋值
arr[2] = 10
```

#### 测试点10.1.2：字符串索引
```typescript
let str = "hello"
let first = str[0]  // 'h'
let last = str[str.length - 1]  // 'o'
```

#### 测试点10.1.3：Record索引
```typescript
type R = Record<string, number>
let r: R = { x: 1, y: 2 }
let val = r["x"]  // number | undefined

// 字面量联合类型
type Keys = "a" | "b"
type R2 = Record<Keys, number>
let r2: R2 = { a: 1, b: 2 }
let a = r2["a"]  // number (非undefined)
```

#### 测试点10.1.4：安全索引 ?.
```typescript
let arr: number[] | null = null
let val = arr?.[0]  // undefined

let str: string | undefined = undefined
let char = str?.[0]  // undefined
```

### 10.2 负向测试

#### 测试点10.2.1：数组越界
```typescript
let arr = [1, 2, 3]
let val = arr[10]  // 运行时: RangeError
```

#### 测试点10.2.2：负索引
```typescript
let arr = [1, 2, 3]
let val = arr[-1]  // 运行时: RangeError
```

#### 测试点10.2.3：字符串索引赋值
```typescript
let str = "hello"
str[0] = 'H'  // 编译错误: 字符串不可变
```

#### 测试点10.2.4：索引类型错误
```typescript
let arr = [1, 2, 3]
let idx: string = "0"
let val = arr[idx]  // 编译错误: 索引必须是数字
```

---

## 11. instanceof 表达式测试

### 11.1 正向测试

#### 测试点11.1.1：基本instanceof
```typescript
class Animal {}
class Dog extends Animal {}

let d = new Dog()
let isAnimal = d instanceof Animal  // true
let isDog = d instanceof Dog  // true

let a = new Animal()
let isDog2 = a instanceof Dog  // false
```

#### 测试点11.1.2：智能转换
```typescript
class Animal {
  name: string = ""
}

class Dog extends Animal {
  bark(): void {}
}

function process(a: Animal): void {
  if (a instanceof Dog) {
    a.bark()  // 智能转换为Dog类型
  }
}
```

#### 测试点11.1.3：null/undefined检查
```typescript
let v: string | null = null
if (v !== null) {
  // v 类型为 string
}
```

### 11.2 负向测试

#### 测试点11.2.1：基本类型instanceof
```typescript
let n = 42
let isNumber = n instanceof number  // 编译错误: 基本类型不能用instanceof
```

#### 测试点11.2.2：null/undefined检查
```typescript
let v = null
let result = v instanceof Object  // false
```

---

## 12. 强制转换表达式测试

### 12.1 正向测试

#### 测试点12.1.1：基本类型转换
```typescript
let a = 42 as number
let b = "hello" as string
let c = true as boolean
```

#### 测试点12.1.2：类型向上转换
```typescript
class Animal {}
class Dog extends Animal {}

let d = new Dog()
let a = d as Animal  // OK, 向上转换
```

#### 测试点12.1.3：联合类型转换
```typescript
let v: string | number = "hello"
let s = v as string  // 运行时检查
```

#### 测试点12.1.4：字面量类型转换
```typescript
let arr = [1, 2, 3] as number[]
let obj = { x: 1 } as { x: number }
```

### 12.2 负向测试

#### 测试点12.2.1：不兼容类型转换
```typescript
let s = "hello" as number  // 编译错误: 类型不兼容
```

#### 测试点12.2.2：运行时转换失败
```typescript
class Animal {}
class Dog extends Animal {}
class Cat extends Animal {}

let a: Animal = new Cat()
let d = a as Dog  // 编译OK, 运行时ClassCastError
```

---

## 13. typeof 表达式测试

### 13.1 正向测试

#### 测试点13.1.1：基本类型typeof
```typescript
let str = typeof "hello"  // "string"
let num = typeof 42  // "number"
let bool = typeof true  // "boolean"
let undef = typeof undefined  // "undefined"
let obj = typeof {}  // "object"
let func = typeof (() => {})  // "function"
```

#### 测试点13.1.2：数值子类型typeof
```typescript
let b = typeof (1 as byte)  // "byte"
let s = typeof (1 as short)  // "short"
let i = typeof (1 as int)  // "int"
let l = typeof (1n as long)  // "long"
let f = typeof (1 as float)  // "float"
let d = typeof (1 as double)  // "double"
```

#### 测试点13.1.3：枚举typeof
```typescript
enum Color { Red, Green, Blue }
let c = typeof Color.Red  // 基类型名称
```

### 13.2 负向测试

#### 测试点13.2.1：类型不匹配判断
```typescript
let v: string | number = "hello"
if (typeof v === "string") {
  // v 类型收窄为 string
}
```

---

## 14. 确保非空表达式测试

### 14.1 正向测试

#### 测试点14.1.1：基本非空断言
```typescript
let v: string | null = "hello"
let s: string = v!  // 断言v非null
```

#### 测试点14.1.2：链式非空
```typescript
class Person {
  name?: string
}

let p: Person | null = new Person()
let name = p!.name!  // 双重非空断言
```

#### 测试点14.1.3：可选链与非空
```typescript
class Service {
  getValue(): string | undefined {
    return "value"
  }
}

let s: Service | null = new Service()
let v = s!.getValue()!  // string
```

### 14.2 负向测试

#### 测试点14.2.1：null值断言
```typescript
let v: string | null = null
let s = v!  // 运行时: NullPointerError
```

#### 测试点14.2.2：undefined值断言
```typescript
let v: string | undefined = undefined
let s = v!  // 运行时: NullPointerError
```

---

## 15. 空值合并表达式测试

### 15.1 正向测试

#### 测试点15.1.1：基本空值合并
```typescript
let a = null ?? "default"  // "default"
let b = undefined ?? "default"  // "default"
let c = "value" ?? "default"  // "value"
```

#### 测试点15.1.2：类型推断
```typescript
let a: string | null = null
let result = a ?? "default"  // string

let b: number | undefined = undefined
let result2 = b ?? 0  // number
```

#### 测试点15.1.3：惰性求值
```typescript
let evaluated = false
let result = "value" ?? (evaluated = true)
// 期望: result="value", evaluated=false (不执行右侧)
```

#### 测试点15.1.4：链式使用
```typescript
let a: string | null | undefined = null
let result = a ?? null ?? "default"  // "default"
```

### 15.2 负向测试

#### 测试点15.2.1：与&&或||混用
```typescript
let a = true && null ?? "default"  // 编译错误: 需要括号
let b = false || undefined ?? "default"  // 编译错误: 需要括号

// 正确写法
let c = (true && null) ?? "default"  // "default"
let d = (false || undefined) ?? "default"  // "default"
```

---

## 16. 一元表达式测试

### 16.1 正向测试

#### 测试点16.1.1：前缀递增/递减
```typescript
let a = 5
let b = ++a  // a=6, b=6

let c = 5
let d = --c  // c=4, d=4
```

#### 测试点16.1.2：后缀递增/递减
```typescript
let a = 5
let b = a++  // a=6, b=5

let c = 5
let d = c--  // c=4, d=5
```

#### 测试点16.1.3：一元加减
```typescript
let a = 5
let b = +a  // 5
let c = -a  // -5

// 类型提升
let x: byte = 5
let y = +x  // int类型
```

#### 测试点16.1.4：按位取反
```typescript
let a = 5  // 0b0101
let b = ~a  // -6 (0b...1010)

let c = 0n
let d = ~c  // -1n (bigint)
```

#### 测试点16.1.5：逻辑非
```typescript
let a = true
let b = !a  // false

let c = false
let d = !c  // true
```

### 16.2 负向测试

#### 测试点16.2.1：非数值递增
```typescript
let s = "hello"
s++  // 编译错误: 不能对string递增
```

#### 测试点16.2.2：常量递增
```typescript
const a = 5
a++  // 编译错误: 不能修改常量
```

#### 测试点16.2.3：只读字段递增
```typescript
class ReadOnly {
  readonly x: number = 1
}

let r = new ReadOnly()
r.x++  // 编译错误: readonly字段不可修改
```

---

## 17. 二元算术表达式测试

### 17.1 正向测试

#### 测试点17.1.1：加法
```typescript
let a = 1 + 2  // 3
let b = 1.5 + 2.5  // 4.0

// 字符串拼接
let c = "hello" + " world"  // "hello world"
let d = "num: " + 42  // "num: 42"

// 类型提升
let e: byte = 1
let f: short = 2
let g = e + f  // int类型
```

#### 测试点17.1.2：减法
```typescript
let a = 5 - 3  // 2
let b = 1.5 - 0.5  // 1.0
let c = 10 - 3.5  // 6.5 (number)
```

#### 测试点17.1.3：乘法
```typescript
let a = 3 * 4  // 12
let b = 2.5 * 2  // 5.0
let c = -3 * 4  // -12
```

#### 测试点17.1.4：除法
```typescript
let a = 10 / 3  // 3 (整数除法)
let b = 10.0 / 3  // 3.333... (浮点除法)
let c = 10 / 3.0  // 3.333... (浮点除法)
```

#### 测试点17.1.5：取余
```typescript
let a = 10 % 3  // 1
let b = -10 % 3  // -1 (符号跟随被除数)
let c = 10 % -3  // 1 (符号跟随被除数)
let d = -10.5 % 3  // -1.5
```

#### 测试点17.1.6：指数
```typescript
let a = 2 ** 3  // 8
let b = 2 ** 0  // 1
let c = 2 ** -1  // 0.5

// bigint指数
let d = 2n ** 10n  // 1024n
let e = 0n ** 0n  // 1n
```

### 17.2 负向测试

#### 测试点17.2.1：除以零
```typescript
let a = 10 / 0  // 运行时: ArithmeticError (整数)
let b = 10.0 / 0  // Infinity (浮点)
let c = 10 % 0  // 运行时: ArithmeticError
```

#### 测试点17.2.2：类型不匹配
```typescript
let a = "hello" - "world"  // 编译错误: string不能相减
let b = true * false  // 编译错误: boolean不能相乘
```

#### 测试点17.2.3：bigint与number混合
```typescript
let a = 5n + 3  // 编译错误: bigint只能与bigint运算
let b = 5n + 3n  // OK
```

---

## 18. 位运算表达式测试

### 18.1 正向测试

#### 测试点18.1.1：按位与
```typescript
let a = 5 & 3  // 1 (0b0101 & 0b0011 = 0b0001)
let b = 0xFF & 0x0F  // 15 (0x0F)
```

#### 测试点18.1.2：按位或
```typescript
let a = 5 | 3  // 7 (0b0101 | 0b0011 = 0b0111)
let b = 0xF0 | 0x0F  // 255 (0xFF)
```

#### 测试点18.1.3：按位异或
```typescript
let a = 5 ^ 3  // 6 (0b0101 ^ 0b0011 = 0b0110)
let b = 0xFF ^ 0xFF  // 0
```

#### 测试点18.1.4：左移
```typescript
let a = 1 << 3  // 8
let b = 1 << 31  // int最大移位

// long移位
let c: long = 1n
let d = c << 40  // long支持更大移位
```

#### 测试点18.1.5：右移
```typescript
let a = 8 >> 3  // 1
let b = -8 >> 3  // -1 (符号扩展)

// 无符号右移
let c = -8 >>> 3  // 正数 (零扩展)
```

### 18.2 负向测试

#### 测试点18.2.1：移位量过大
```typescript
let a = 1 << 32  // 运行时行为: 使用掩码 (32 & 0x1F = 0)
let b: long = 1n
let c = b << 64  // 运行时行为: 使用掩码 (64 & 0x3F = 0)
```

#### 测试点18.2.2：非整数移位
```typescript
let a = 1 << 2.5  // 编译错误: 移位量必须是整数
```

---

## 19. 关系表达式测试

### 19.1 正向测试

#### 测试点19.1.1：数值比较
```typescript
let a = 5 < 10  // true
let b = 5 > 10  // false
let c = 5 <= 5  // true
let d = 5 >= 5  // true
```

#### 测试点19.1.2：字符串比较
```typescript
let a = "a" < "b"  // true (字典序)
let b = "abc" < "abd"  // true
let c = "abc" < "ab"  // false
```

#### 测试点19.1.3：布尔比较
```typescript
let a = false < true  // true
let b = true > false  // true
```

#### 测试点19.1.4：枚举比较
```typescript
enum Color { Red, Green, Blue }
let a = Color.Red < Color.Green  // true
let b = Color.Blue > Color.Red  // true
```

### 19.2 负向测试

#### 测试点19.2.1：类型不匹配
```typescript
let a = 5 < "10"  // 编译错误: number与string不可比较
let b = true < 1  // 编译错误: boolean与number不可比较
```

---

## 20. 相等表达式测试

### 20.1 正向测试

#### 测试点20.1.1：基本相等
```typescript
let a = 5 == 5  // true
let b = 5 == 6  // false
let c = 5 != 5  // false
let d = 5 != 6  // true
```

#### 测试点20.1.2：严格相等
```typescript
let a = 5 === 5  // true
let b = null === undefined  // false
let c = null == undefined  // true (仅此特殊)
let d = null === null  // true
let e = undefined === undefined  // true
```

#### 测试点20.1.3：对象相等
```typescript
class Point {
  x: number = 0
  y: number = 0
}

let p1 = new Point()
let p2 = new Point()
let p3 = p1

let a = p1 == p2  // false (不同对象)
let b = p1 == p3  // true (同一对象)
let c = p1 === p2  // false
let d = p1 === p3  // true
```

#### 测试点20.1.4：NaN比较
```typescript
let nan = NaN
let a = nan == nan  // false
let b = nan === nan  // false
let c = nan != nan  // true (检测NaN的方法)
```

#### 测试点20.1.5：+0和-0比较
```typescript
let a = +0
let b = -0
let c = a == b  // true
let d = a === b  // true
```

### 20.2 负向测试

#### 测试点20.2.1：类型不匹配
```typescript
let a = 5 == "5"  // 编译错误: 类型不匹配
let b = true === 1  // 编译错误: 类型不匹配
```

---

## 21. 逻辑表达式测试

### 21.1 正向测试

#### 测试点21.1.1：逻辑与
```typescript
let a = true && true  // true
let b = true && false  // false
let c = false && true  // false (短路)
let d = false && (throw new Error())  // 不抛出异常(短路)
```

#### 测试点21.1.2：逻辑或
```typescript
let a = true || false  // true (短路)
let b = false || true  // true
let c = false || false  // false
let d = true || (throw new Error())  // 不抛出异常(短路)
```

#### 测试点21.1.3：布尔位运算
```typescript
let a = true & false  // false
let b = true | false  // true
let c = true ^ false  // true (异或)

// 注意: 不短路
let x = false & (throw new Error())  // 抛出异常
let y = true | (throw new Error())  // 抛出异常
```

### 21.2 负向测试

#### 测试点21.2.1：非布尔操作数
```typescript
let a = 1 && 2  // 编译错误: 需要布尔类型
let b = 0 || 1  // 编译错误: 需要布尔类型
```

---

## 22. 赋值表达式测试

### 22.1 正向测试

#### 测试点22.1.1：简单赋值
```typescript
let a: number
a = 5  // a = 5

// 链式赋值
let x: number, y: number, z: number
x = y = z = 10  // x=y=z=10
```

#### 测试点22.1.2：复合赋值
```typescript
let a = 10
a += 5  // a = 15
a -= 3  // a = 12
a *= 2  // a = 24
a /= 4  // a = 6
a %= 4  // a = 2

// 位运算复合赋值
let b = 0xF0
b &= 0x0F  // b = 0
b |= 0xFF  // b = 0xFF
b ^= 0xF0  // b = 0x0F
b <<= 4  // b = 0xF0
b >>= 4  // b = 0x0F
b >>>= 2  // 无符号右移
```

#### 测试点22.1.3：空值合并赋值
```typescript
let a: string | null = null
a ??= "default"  // a = "default"

let b: string | null = "value"
b ??= "default"  // b = "value" (不修改)
```

#### 测试点22.1.4：数组元素赋值
```typescript
let arr = [1, 2, 3]
arr[0] = 10  // OK
```

### 22.2 负向测试

#### 测试点22.2.1：类型不匹配
```typescript
let a: number = 5
a = "hello"  // 编译错误: 类型不匹配
```

#### 测试点22.2.2：常量赋值
```typescript
const a = 5
a = 10  // 编译错误: 常量不可修改
```

#### 测试点22.2.3：readonly字段赋值
```typescript
class ReadOnly {
  readonly x: number = 1
}

let r = new ReadOnly()
r.x = 2  // 编译错误: readonly字段不可赋值
```

#### 测试点22.2.4：数组越界赋值
```typescript
let arr = [1, 2, 3]
arr[10] = 5  // 运行时: RangeError
```

---

## 23. 三元条件表达式测试

### 23.1 正向测试

#### 测试点23.1.1：基本三元表达式
```typescript
let a = true ? 1 : 2  // 1
let b = false ? 1 : 2  // 2
```

#### 测试点23.1.2：类型推断
```typescript
let a = true ? 1 : 2  // int
let b = true ? 1 : 2.5  // number
let c = true ? "a" : "b"  // string
let d = true ? 1 : "a"  // number | string
```

#### 测试点23.1.3：嵌套三元
```typescript
let a = 1
let result = a > 0 ? "positive" : a < 0 ? "negative" : "zero"
// 右结合: a > 0 ? "positive" : (a < 0 ? "negative" : "zero")
```

#### 测试点23.1.4：短路求值
```typescript
let evaluated = false
let result = true ? 1 : (evaluated = true)
// 期望: result=1, evaluated=false (不执行false分支)
```

### 23.2 负向测试

#### 测试点23.2.1：非布尔条件
```typescript
let a = 1 ? 2 : 3  // 编译错误: 条件必须是布尔类型
let b = "hello" ? 1 : 2  // 编译错误: 条件必须是布尔类型
```

#### 测试点23.2.2：类型不兼容
```typescript
let a: number = true ? 1 : "hello"  // 编译错误: 类型不兼容
```

---

## 24. Lambda表达式测试

### 24.1 正向测试

#### 测试点24.1.1：基本Lambda
```typescript
let add = (a: number, b: number): number => a + b
let result = add(1, 2)  // 3

// 无参数
let getVal = (): number => 42

// 无返回值
let log = (s: string): void => { console.log(s) }
```

#### 测试点24.1.2：类型推断
```typescript
let add = (a: number, b: number) => a + b  // 返回类型推断为number
let isPositive = (n: number) => n > 0  // 返回类型推断为boolean
```

#### 测试点24.1.3：变量捕获
```typescript
let multiplier = 2
let multiply = (x: number): number => x * multiplier
let result = multiply(5)  // 10

// 捕获外部变量
function createCounter(): () => number {
  let count = 0
  return () => ++count
}
let counter = createCounter()
counter()  // 1
counter()  // 2
```

#### 测试点24.1.4：this捕获
```typescript
class Counter {
  private count = 0
  
  increment(): void {
    let f = () => {
      this.count++  // this指向Counter实例
    }
    f()
  }
  
  getCount(): number {
    return this.count
  }
}

let c = new Counter()
c.increment()
c.getCount()  // 1
```

#### 测试点24.1.5：异步Lambda
```typescript
let fetchData = async (url: string): Promise<string> => {
  // 异步操作
  return "data"
}
```

### 24.2 负向测试

#### 测试点24.2.1：this指向问题
```typescript
class Counter {
  private count = 0
  
  increment(): void {
    let f = function() {
      // this.count++  // 编译错误: function中this不指向Counter
    }
  }
}
```

#### 测试点24.2.2：修改捕获的const变量
```typescript
const x = 5
let f = () => {
  // x = 10  // 编译错误: 不能修改const变量
}
```

---

## 25. 常量表达式测试

### 25.1 正向测试

#### 测试点25.1.1：基本常量表达式
```typescript
const a = 10
const b = 20
const c = a + b  // 编译时常量

const d = 2 * 3 + 4  // 编译时求值为10
const e = (10 > 5) ? 1 : 2  // 编译时求值为1
```

#### 测试点25.1.2：数值运算常量
```typescript
const a = 1 + 2  // 3
const b = 10 - 3  // 7
const c = 4 * 5  // 20
const d = 15 / 3  // 5
const e = 17 % 5  // 2
const f = 2 ** 10  // 1024
```

#### 测试点25.1.3：位运算常量
```typescript
const a = 5 & 3  // 1
const b = 5 | 3  // 7
const c = 5 ^ 3  // 6
const d = ~5  // -6
const e = 1 << 3  // 8
const f = 8 >> 2  // 2
```

#### 测试点25.1.4：逻辑运算常量
```typescript
const a = true && false  // false
const b = true || false  // true
const c = !true  // false
```

### 25.2 负向测试

#### 测试点25.2.1：非常量引用
```typescript
let x = 5
const a = x + 10  // 编译错误: x不是常量
```

#### 测试点25.2.2：函数调用
```typescript
function getValue(): number { return 5 }
const a = getValue()  // 编译错误: 函数调用不是常量表达式
```

---

## 26. 字符串插值表达式测试

### 26.1 正向测试

#### 测试点26.1.1：基本插值
```typescript
let name = "Alice"
let greeting = `Hello, ${name}!`  // "Hello, Alice!"

let a = 5
let b = 3
let expr = `${a} + ${b} = ${a + b}`  // "5 + 3 = 8"
```

#### 测试点26.1.2：嵌套表达式
```typescript
let obj = { x: 1, y: 2 }
let str = `Point(${obj.x}, ${obj.y})`  // "Point(1, 2)"

let arr = [1, 2, 3]
let arrStr = `Array: ${arr.join(", ")}`  // "Array: 1, 2, 3"
```

#### 测试点26.1.3：多行字符串
```typescript
let multiLine = `Line 1
Line 2
Line 3`
```

#### 测试点26.1.4：转义字符
```typescript
let escaped = `Backtick: \`, Dollar: \$`  // "Backtick: `, Dollar: $"
```

---

## 27. 运行时错误测试

### 27.1 正向测试（预期运行时错误）

#### 测试点27.1.1：数组越界
```typescript
let arr = [1, 2, 3]
try {
  let val = arr[10]  // RangeError
} catch (e) {
  // 捕获RangeError
}
```

#### 测试点27.1.2：除以零
```typescript
try {
  let a = 10 / 0  // ArithmeticError (整数)
} catch (e) {
  // 捕获ArithmeticError
}

try {
  let b = 10 % 0  // ArithmeticError
} catch (e) {
  // 捕获ArithmeticError
}
```

#### 测试点27.1.3：类型转换失败
```typescript
class Animal {}
class Dog extends Animal {}
class Cat extends Animal {}

let a: Animal = new Cat()
try {
  let d = a as Dog  // ClassCastError
} catch (e) {
  // 捕获ClassCastError
}
```

#### 测试点27.1.4：空指针解引用
```typescript
let v: string | null = null
try {
  let s = v!  // NullPointerError
} catch (e) {
  // 捕获NullPointerError
}
```

---

## 28. 边界条件测试

### 28.1 正向测试

#### 测试点28.1.1：数值边界
```typescript
// 整数边界
let maxInt = 2147483647  // int最大值
let minInt = -2147483648  // int最小值

// 溢出行为
let a: int = 2147483647 + 1  // 溢出行为

// 浮点特殊值
let inf = 1.0 / 0.0  // Infinity
let negInf = -1.0 / 0.0  // -Infinity
let nan = 0.0 / 0.0  // NaN
```

#### 测试点28.1.2：移位边界
```typescript
// int移位 (0-31)
let a = 1 << 0  // 1
let b = 1 << 31  // 最小负数
let c = 1 << 32  // 等价于 1 << 0 (使用掩码)

// long移位 (0-63)
let d: long = 1n << 63  // 最小负数
let e: long = 1n << 64  // 等价于 1n << 0
```

#### 测试点28.1.3：空数组边界
```typescript
let arr: number[] = []
let length = arr.length  // 0
let val = arr[0]  // 运行时: RangeError（索引等于 length）
```

---

## 测试覆盖总结

| 类别 | 正向测试 | 负向测试 | 总计 |
|------|---------|---------|------|
| 运算符优先级与结合性 | 3 | 2 | 5 |
| 表达式求值顺序 | 4 | 1 | 5 |
| 字面量 | 4 | 2 | 6 |
| 数组字面量 | 8 | 7 | 15 |
| 对象字面量 | 5 | 7 | 12 |
| 展开表达式 | 4 | 2 | 6 |
| 字段访问表达式 | 5 | 4 | 9 |
| 方法调用表达式 | 5 | 4 | 9 |
| 函数调用表达式 | 7 | 4 | 11 |
| 索引表达式 | 4 | 4 | 8 |
| instanceof表达式 | 3 | 2 | 5 |
| 强制转换表达式 | 4 | 2 | 6 |
| typeof表达式 | 3 | 1 | 4 |
| 确保非空表达式 | 3 | 2 | 5 |
| 空值合并表达式 | 4 | 1 | 5 |
| 一元表达式 | 5 | 3 | 8 |
| 二元算术表达式 | 6 | 3 | 9 |
| 位运算表达式 | 5 | 2 | 7 |
| 关系表达式 | 4 | 1 | 5 |
| 相等表达式 | 5 | 1 | 6 |
| 逻辑表达式 | 3 | 1 | 4 |
| 赋值表达式 | 4 | 4 | 8 |
| 三元条件表达式 | 4 | 2 | 6 |
| Lambda表达式 | 5 | 2 | 7 |
| 常量表达式 | 4 | 2 | 6 |
| 字符串插值表达式 | 4 | 0 | 4 |
| 运行时错误 | 4 | 0 | 4 |
| 边界条件 | 3 | 0 | 3 |
| **总计** | **118** | **66** | **188** |

---

## 附录：测试执行建议

### 测试环境配置
1. 确保ArkTS编译器版本一致
2. 配置合适的运行时环境
3. 准备测试框架（如Jest风格的测试框架）

### 测试执行顺序
1. 先执行编译时错误测试（负向测试）
2. 再执行运行时测试（正向测试）
3. 最后执行边界条件和运行时错误测试

### 测试报告
1. 记录每个测试点的执行结果
2. 标注失败的测试用例和原因
3. 统计测试覆盖率

---

*文档版本: 1.0*
*基于: ArkTS语言规范第7章（表达式）*
*创建日期: 2026-05-22*
---

## 29. 测试设计完善项（基于当前执行结果）

### 29.1 设计目标

本节用于补齐“规范预期、实现现状、用例归类”之间的追踪关系。表达式测试不只验证编译成功或失败，还需要区分以下三类结果：

1. 规范明确要求的编译期错误：用例应放入 `compile-fail/`。
2. 规范明确允许编译但运行期可能抛错：用例应放入 `runtime/`，并捕获稳定错误类型或稳定输出。
3. 规范允许但当前实现尚不支持或行为不一致：用例应标记为 `implementation-gap` 或在测试报告中单独归档，避免误判为测试设计错误。

### 29.2 现有用例执行风险清单

依据 `test_report_20260602_192257.md` 和 `failure_summary_20260602_192257.txt`，当前设计需要补充以下判定规则：

| 用例 | 当前设计归类 | 实际结果 | 设计修正建议 |
|---|---|---|---|
| `EXPR_PASS_008_eval_exception_propagation` | compile-pass | 编译失败，`+` 操作数类型错误 | 将“异常传播”拆成运行时错误表达式；避免使用不满足二元 `+` 类型规则的表达式。 |
| `EXPR_PASS_009_numeric_literals` | compile-pass | `Double` 不能赋给 `Float` | 数值字面量用例必须显式覆盖 `float`/`double` 推断差异，避免默认把小数字面量当作 `float`。 |
| `EXPR_PASS_020_array_union_context` | compile-pass | 数组字面量在 union 上下文推断歧义 | 保留为负向或歧义用例；正向 union 上下文必须保证只有一个候选类型可匹配。 |
| `EXPR_PASS_049_record_index` | compile-pass | Record 键写法/索引类型不匹配 | Record 字面量和索引测试需单独确认键语法；字符串字面量键和普通标识符键不能混用。 |
| `EXPR_PASS_050_safe_index` | compile-pass | `char` 是预定义类型，不能作变量名 | 用例命名避免使用 ArkTS 预定义类型名，例如 `char`。 |
| `EXPR_PASS_053_null_check_narrowing` | compile-pass | 推断为 `never`，调用签名不匹配 | null check narrowing 应拆分为 `instanceof` 智能转换和 nullish 安全访问两类，不假设 TS 风格窄化。 |
| `EXPR_PASS_059_basic_typeof` | compile-pass | class composite 缺少目标类型 | 对象字面量参与 `typeof` 时必须提供明确 class/interface 上下文。 |
| `EXPR_PASS_067_basic_nullish_coalescing` | compile-pass | `null ??` / `undefined ??` 组合被当前编译器拒绝 | 规范层面继续保留空值合并测试；实现层面标记为兼容性差异或改写为有显式 nullish 类型的变量。 |
| `EXPR_PASS_101_nullish_coalescing_assignment` | compile-pass | `??=` 语法不被当前编译器接受 | 将 `??=` 作为实现差异项；若本地规范列出该语法，应保留单独兼容性测试。 |
| `EXPR_RT_005_array_negative_index` | runtime | 编译期报负索引错误 | 负整数常量索引应归入 compile-fail；运行时负索引用变量表达式触发。 |
| `EXPR_FAIL_044_instanceof_primitive` | compile-fail | 编译成功，仅 warning | 改为 warning 预期或 compile-pass；规范允许编译期已知 true/false 时给 warning。 |
| `EXPR_FAIL_054_float_shift_amount` | compile-fail | 编译成功 | 若规范要求移位量经转换或实现允许，应转为边界/实现差异测试；不要作为稳定 compile-fail。 |
| `EXPR_FAIL_059/060_logical_non_boolean` | compile-fail | 编译成功 | ArkTS 中整数值可用于逻辑条件的规则需要与 `&&`/`||` 表达式规则分开验证，当前用例归类需复核。 |
| `EXPR_FAIL_064/065_ternary_non_boolean_condition` | compile-fail | 编译成功 | 条件表达式条件位是否允许非 boolean 需要按本地规范和实现结果单独建兼容性用例。 |
| `EXPR_FAIL_067/068_const_expression_*` | compile-fail | 编译成功 | `const` 变量初始化不等同于“必须是规范常量表达式”；常量表达式测试应限定在 enum initializer、const context 或规范明确要求常量的位置。 |

### 29.3 需要新增或细化的测试点

#### 测试点29.3.1：数组字面量 union 上下文唯一匹配

目标：验证数组字面量在 union 上下文中只有一个候选类型可匹配时编译通过，多候选匹配时编译失败。

建议用例：

```typescript
let ok1: string[] | int[] = ["a", "b"]       // OK，只匹配 string[]
let ok2: [int, string] | string[] = [1, "a"] // OK，只匹配 tuple
let bad: number[] | [number, number] = [1, 2] // compile-time error，候选歧义
```

#### 测试点29.3.2：对象字面量必须有目标类型

目标：验证对象字面量作为 standalone expression 时无法推断类型；参与 `typeof`、函数实参、赋值时必须有 class/interface/Record 上下文。

建议用例：

```typescript
class Point {
  x: int = 0
  y: int = 0
}

let p: Point = { x: 1, y: 2 } // OK
let t = typeof p              // OK
let bad = typeof { x: 1 }     // compile-time error，缺少目标类型
```

#### 测试点29.3.3：nullish coalescing 的显式类型上下文

目标：避免直接使用裸 `null ?? value` 或 `undefined ?? value` 导致实现差异，优先覆盖规范中的 nullish 类型。

建议用例：

```typescript
let s1: string | undefined = undefined
let r1: string = s1 ?? "fallback"

let s2: string | null = null
let r2: string = s2 ?? "fallback"

let s3: string | undefined = "value"
let r3: string = s3 ?? failIfEvaluated()
```

负向用例：

```typescript
let a: string | undefined = undefined
let b = a ?? "x" || "y" // compile-time error，未加括号混用 ?? 和 ||
```

#### 测试点29.3.4：`??=` 作为兼容性/实现差异测试

目标：如果本地 `09-expressions.md` 将 `??=` 归入复合赋值，应设计为单独测试点，不和普通赋值表达式混在一起。

建议归类：

```typescript
let v: string | undefined = undefined
v ??= "fallback"
```

当前执行结果显示该语法报 `Unexpected token '??='`，因此在当前环境中应标记为 `implementation-gap`，不计入稳定 compile-pass。

#### 测试点29.3.5：负索引的编译期与运行期分层

目标：区分常量负索引和运行时计算得到的负索引。

建议用例：

```typescript
let arr = [1, 2, 3]
let bad = arr[-1] // compile-time error，常量索引小于 0
```

```typescript
let arr = [1, 2, 3]
let i: int = getNegativeIndex()
try {
  let v = arr[i] // runtime RangeError
} catch (e) {
  // expect RangeError
}
```

#### 测试点29.3.6：`instanceof` 编译期已知结果

目标：验证 `instanceof` 在编译期可判定为 true/false 时应产生 warning，而不是 compile-time error。

建议用例：

```typescript
class A {}
class B {}
let a = new A()
let r1 = a instanceof A // warning：always true
let r2 = a instanceof B // warning：always false
```

#### 测试点29.3.7：常量表达式测试上下文

目标：把“常量表达式”与普通 `const` 初始化分离。普通 `const` 可以从变量或函数调用初始化；只有规范明确要求常量的位置才应使用 compile-fail。

建议正向用例：

```typescript
let x = 5
const a = x + 10
const b = getValue()
```

建议负向用例：

```typescript
enum E {
  A = getValue(), // compile-time error，enum initializer 需要常量表达式或后续成员显式初始化规则
  B
}
```

#### 测试点29.3.8：预定义类型名不可作为标识符

目标：覆盖词法/命名与表达式用例交叉风险，避免用例本身因命名失败。

建议负向用例：

```typescript
let char = "x" // compile-time error，char 是预定义类型名
```

建议命名规范：表达式测试中的局部变量不要使用 `byte`、`short`、`int`、`long`、`float`、`double`、`number`、`boolean`、`char`、`string`、`Object`、`Any`、`null`、`undefined` 等预定义类型或字面量名。

### 29.4 执行和报告规则补充

1. `compile-pass` 用例必须同时满足“编译成功”和“运行成功”；若只验证编译行为，应在文件名或 manifest 中标记 `compile-only`。
2. `compile-fail` 用例不得把 warning 当成 error；warning 应单独统计。
3. `runtime` 用例必须避免被编译期常量折叠提前拒绝，例如负索引、除零、空值断言等应优先使用变量表达式触发。
4. 对规范允许但当前编译器不支持的点，报告中使用 `implementation-gap`，不要降低规范预期。
5. 对规范未明确的点，测试设计中必须标注“skill 文档未明确说明，待确认”，不能用 TypeScript 习惯推断 ArkTS 语义。

### 29.5 覆盖统计修订建议

当前 ETS 目录实际包含：

| 分组 | 数量 | 说明 |
|---|---:|---|
| `compile-pass` | 122 | 预期编译并运行成功 |
| `compile-fail` | 70 | 预期编译失败 |
| `runtime` | 8 | 预期编译成功并验证运行期错误 |
| **合计** | **200** | 以 `ets_case_manifest.json` 为准 |

原覆盖总结表中的合计为 188，与 ETS manifest 不一致。后续维护时应以 manifest 为源数据生成统计表，避免测试设计文档和用例目录漂移。
---

## Added Expression Coverage 2026-06-02

This supplement extends the expression test design with cases derived from
`spec/expressions.md`.

### Positive Cases

- `EXPR_PASS_123_parenthesized_nullish_logical`: verifies that `??` can be
  combined with `&&` and `||` when the nullish expression is explicitly
  parenthesized.
- `EXPR_PASS_124_array_element_reference_field_update`: verifies that an array
  indexing expression over reference elements produces a variable whose fields
  can be modified.
- `EXPR_PASS_125_string_index_integer_subtypes`: verifies string indexing with
  `int`, `byte`, and `short` index expressions.
- `EXPR_PASS_126_lambda_creation_no_execution`: verifies that evaluating a
  lambda expression creates a function value but does not execute the lambda
  body.
- `EXPR_PASS_127_lambda_contextual_parameter`: verifies contextual parameter
  typing for lambdas passed to a function-typed parameter.
- `EXPR_PASS_128_cast_array_literal_target_type`: verifies target type usage in
  a cast expression over an array literal.
- `EXPR_PASS_129_instanceof_erased_generic_type`: verifies `instanceof` against
  the erased generic class name.
- `EXPR_PASS_130_safe_index_present_value`: verifies optional array indexing
  when the receiver is non-nullish.
- `EXPR_PASS_131_nonnull_result_type_assignment`: verifies that postfix `!`
  produces the non-nullish variant of the operand type.
- `EXPR_PASS_132_ternary_right_associative`: reinforces right associativity of
  the ternary operator.

### Negative Cases

- `EXPR_FAIL_071_this_optional_access`: `this?.` is a compile-time error.
- `EXPR_FAIL_072_super_optional_access`: `super?.` is a compile-time error.
- `EXPR_FAIL_073_parameterized_generic_instanceof`: parameterized generic type
  use in `instanceof` is a compile-time error.
- `EXPR_FAIL_074_string_long_index`: string index expression must be `byte`,
  `short`, or `int`; `long` is rejected.
- `EXPR_FAIL_075_array_float_index`: array index expression rejects floating
  point index types.
- `EXPR_FAIL_076_lambda_return_type_mismatch`: lambda return expression must be
  assignable to the declared return type.
- `EXPR_FAIL_077_lambda_parameter_type_mismatch`: lambda parameter type must be
  compatible with the contextual function type.
- `EXPR_FAIL_078_nonnull_assignment_type_mismatch`: postfix `!` removes
  nullishness but does not change the underlying non-nullish type.

### Runtime Cases

- `EXPR_RT_009_string_index_out_of_bounds`: string indexing outside `[0, length)`
  throws `RangeError`.
- `EXPR_RT_010_lambda_exception_propagation`: exceptions thrown by a lambda body
  propagate to the caller.

### Additional Expansion 2026-06-02

The second expansion adds `EXPR_PASS_133` through `EXPR_PASS_160`,
`EXPR_FAIL_079` through `EXPR_FAIL_096`, and `EXPR_RT_011` through
`EXPR_RT_013`.

Focus areas:

- Evaluation order for function, method, constructor, indexing, and indexed
  assignment expressions.
- `Record` finite-key and open-key indexing through bracket notation.
- Chained safe access and safe method calls, including skipped argument
  evaluation when the receiver is nullish.
- Assignment and lvalue result behavior for static fields, array elements,
  postfix/prefix increment, and compound assignment.
- Lambda block returns and nested lambda captures.
- Additional casts, parenthesized expressions, multidimensional indexing,
  `instanceof` false result, nullish reassignment through `??`, and rest/spread
  with an empty array.
- Negative lvalue/type cases: calling non-functions, assigning through safe
  access/indexing, static optional calls, invalid `Record` keys/values, invalid
  index types, assigning to call results, invalid unary/bitwise/additive
  operands, lambda return mismatch, ternary union mismatch, and numeric literal
  cast range checks.
- Runtime abrupt-completion checks for string negative indexing, function-call
  argument evaluation, and indexing receiver evaluation.
