# ArkTS Names, Declarations and Scopes 测试设计脑图

## 1. Names 测试

### 1.1 简单名称（Simple Name）
- **测试场景**: 使用单个标识符作为名称
- **测试用例**:
  ```typescript
  let x: number = 10
  const PI: number = 3.14

  function foo(): void {}

  class Person {}
  ```
- **预期结果**: 简单名称可以正常声明和使用

### 1.2 限定名称（Qualified Name）- 模块导入
- **测试场景**: 使用 `import * as N` 导入模块并访问
- **测试用例**:
  ```typescript
  import * as MathLib from "math"
  let value: number = MathLib.sqrt(16)
  ```
- **预期结果**: 可以通过限定名称访问导出实体

### 1.3 限定名称（Qualified Name）- 类静态成员
- **测试场景**: 通过类名访问静态成员
- **测试用例**:
  ```typescript
  class MyClass {
    static staticField: number = 10
    static staticMethod(): number {
      return 20
    }
  }

  let field: number = MyClass.staticField
  let result: number = MyClass.staticMethod()
  ```
- **预期结果**: 可以通过限定名称访问类的静态成员

### 1.4 限定名称（Qualified Name）- 实例成员
- **测试场景**: 通过实例访问实例成员
- **测试用例**:
  ```typescript
  class Person {
    name: string = "Alice"
    greet(): string {
      return "Hello"
    }
  }

  let person: Person = new Person()
  let n: string = person.name
  let g: string = person.greet()
  ```
- **预期结果**: 可以通过实例限定名称访问实例成员

---

## 2. Declarations 测试

### 2.1 可区分的声明（不同名称）
- **测试场景**: 声明多个不同名称的实体
- **测试用例**:
  ```typescript
  const PI = 3.14
  const pi = 3
  function Pi() {}
  type IP = number[]
  class A {
    static method() {}
    method() {}
    field: number = PI
    static field: number = PI + pi
  }
  ```
- **预期结果**: 不同名称的声明可以共存

### 2.2 不可区分的声明（应该编译错误）
- **测试场景**: 声明名称冲突
- **测试用例**:
  ```typescript
  // compile-time error: The constant and the function have the same name.
  const PI = 3.14
  function PI() { return 3.14 }
  ```
- **预期结果**: 编译错误，名称冲突

### 2.3 类型与变量名称冲突（应该编译错误）
- **测试场景**: 类型和变量使用相同名称
- **测试用例**:
  ```typescript
  // compile-time error: The type and the variable have the same name.
  class Person {}
  let Person: Person
  ```
- **预期结果**: 编译错误，类型和变量名称不能相同

### 2.4 字段与方法名称冲突（应该编译错误）
- **测试场景**: 类中字段和方法使用相同名称
- **测试用例**:
  ```typescript
  // compile-time error: The field and the method have the same name.
  class C {
    counter: number = 0
    counter(): number {
      return this.counter
    }
  }
  ```
- **预期结果**: 编译错误，字段和方法名称不能相同

### 2.5 与预定义类型名称冲突（应该编译错误）
- **测试场景**: 声明与预定义类型或标准库同名的实体
- **测试用例**:
  ```typescript
  // compile-time error: Name clashes with predefined type or standard library
  let number: number = 1
  let String = true
  function Record () {}
  interface Object {}
  let Array = 42
  ```
- **预期结果**: 编译错误，不能使用预定义类型名称

### 2.6 Ambient 和 Non-Ambient 冲突（应该编译错误）
- **测试场景**: 同一模块中 ambient 和 non-ambient 声明指向同一实体
- **测试用例**:
  ```typescript
  // compile-time error: ambient and non-ambient declarations
  declare function foo()
  function foo() {}
  ```
- **预期结果**: 编译错误，ambient 和 non-ambient 不能同时声明

---

## 3. Declaration Distinguishable by Signatures 测试

### 3.1 函数重载（可区分的签名）
- **测试场景**: 不同签名的同名函数
- **测试用例**:
  ```typescript
  function foo() {}
  function foo(x: number) {}
  function foo(x: number[]) {}
  function foo(x: string) {}
  ```
- **预期结果**: 不同签名的函数可以重载

### 3.2 重载等价签名（应该编译错误）
- **测试场景**: 重载等价的签名
- **测试用例**:
  ```typescript
  // Functions have overload-equivalent signatures
  function foo(x: number) {}
  function foo(y: number) {}
  ```
- **预期结果**: 编译错误，重载等价的签名冲突

### 3.3 类型擦除导致等价签名（应该编译错误）
- **测试场景**: 泛型类型擦除导致签名等价
- **测试用例**:
  ```typescript
  // Functions have overload-equivalent signatures because of type erasure
  function bar(x: Array<number>) {}
  function bar(x: Array<string>) {}
  ```
- **预期结果**: 编译错误，类型擦除后签名等价

### 3.4 不同作用域的同名函数（应该编译错误）
- **测试场景**: 不同作用域的同名函数导入到同一作用域
- **测试用例**:
  ```typescript
  import {foo, goo as bar} from "some module"

  function foo() {} // compile-time error: duplicate declaration
  function bar() {} // compile-time error: duplicate declaration
  ```
- **预期结果**: 编译错误，重复声明

---

## 4. Scopes 测试

### 4.1 Module Level Scope - 常量和变量
- **测试场景**: 模块级作用域的常量和变量
- **测试用例**:
  ```typescript
  let moduleVar: number = 10
  const MODULE_CONST: string = "module"

  function testModuleScope(): void {
    console.log(moduleVar)      // 可访问
    console.log(MODULE_CONST)   // 可访问
  }

  moduleVar = 20  // 可修改
  ```
- **预期结果**: 模块级变量和常量从声明处到模块结束可访问

### 4.2 Module Level Scope - 其他实体
- **测试场景**: 模块级作用域的其他实体（类、函数等）
- **测试用例**:
  ```typescript
  // 可以在声明前使用（函数提升）
  let result: number = add(10, 20)

  function add(a: number, b: number): number {
    return a + b
  }

  class Person {
    name: string = "Alice"
  }

  let person: Person = new Person()
  ```
- **预期结果**: 类、函数等在整个模块作用域可访问

### 4.3 Module Level Scope - Export
- **测试场景**: 导出实体可在其他模块访问
- **测试用例**:
  ```typescript
  // module1.ets
  export let exportedVar: number = 10
  export function exportedFunc(): void {}

  // module2.ets
  import { exportedVar, exportedFunc } from "./module1"
  console.log(exportedVar)
  exportedFunc()
  ```
- **预期结果**: 导出的实体可在其他模块访问

### 4.4 Namespace Level Scope - 基本访问
- **测试场景**: 命名空间级作用域
- **测试用例**:
  ```typescript
  namespace MyNamespace {
    let nsVar: number = 10

    export function nsFunc(): void {
      console.log(nsVar)  // 可访问
    }

    namespace InnerNS {
      export function innerFunc(): void {
        console.log(nsVar)  // 可访问外层命名空间的变量
      }
    }
  }
  ```
- **预期结果**: 命名空间成员在整个命名空间及嵌套命名空间可访问

### 4.5 Namespace Level Scope - 导出实体访问
- **测试场景**: 通过限定名称访问命名空间导出实体
- **测试用例**:
  ```typescript
  namespace MyNamespace {
    export let exportedValue: number = 10
  }

  let value: number = MyNamespace.exportedValue  // 需要限定名称
  ```
- **预期结果**: 导出的命名空间成员需要通过限定名称访问

### 4.6 Class Level Scope - 基本访问
- **测试场景**: 类级作用域
- **测试用例**:
  ```typescript
  class Person {
    private privateField: number = 10
    protected protectedField: string = "protected"
    public publicField: boolean = true

    method(): void {
      console.log(this.privateField)    // 可访问
      console.log(this.protectedField)  // 可访问
      console.log(this.publicField)     // 可访问
    }
  }
  ```
- **预期结果**: 类成员在类内部可访问

### 4.7 Class Level Scope - this 和 super
- **测试场景**: 使用 this 和 super 访问类成员
- **测试用例**:
  ```typescript
  class Parent {
    protected value: number = 10

    method(): number {
      return this.value
    }
  }

  class Child extends Parent {
    protected value: number = 20

    method(): number {
      return super.method()  // 调用父类方法
    }

    getValue(): number {
      return this.value  // 访问子类字段
    }
  }
  ```
- **预期结果**: this 和 super 正确访问类成员

### 4.8 Class Level Scope - 静态和实例成员同名
- **测试场景**: 类的静态成员和实例成员同名
- **测试用例**:
  ```typescript
  class Example {
    static field: number = 10
    field: number = 20

    static method(): number {
      return 100
    }

    method(): number {
      return 200
    }
  }

  let staticField: number = Example.field
  let staticMethod: number = Example.method()

  let instance: Example = new Example()
  let instanceField: number = instance.field
  let instanceMethod: number = instance.method()
  ```
- **预期结果**: 静态和实例成员可同名，通过上下文区分

### 4.9 Interface Level Scope
- **测试场景**: 接口级作用域
- **测试用例**:
  ```typescript
  interface IShape {
    name: string
    area(): number
  }

  class Circle implements IShape {
    name: string = "circle"
    radius: number = 5

    area(): number {
      return Math.PI * this.radius * this.radius
    }
  }
  ```
- **预期结果**: 接口成员默认 public，可在实现类中访问

### 4.10 Type Parameter Scope - Class
- **测试场景**: 类的类型参数作用域
- **测试用例**:
  ```typescript
  class Container<T> {
    value: T

    constructor(value: T) {
      this.value = value
    }

    getValue(): T {
      return this.value
    }

    // 静态成员不能使用类型参数 T
    // static staticMethod(): T { return this.value }  // compile-time error
  }
  ```
- **预期结果**: 类型参数在整个类声明中可访问（排除静态成员）

### 4.11 Type Parameter Scope - Interface
- **测试场景**: 接口的类型参数作用域
- **测试用例**:
  ```typescript
  interface IContainer<T> {
    value: T
    getValue(): T
  }

  class Container<T> implements IContainer<T> {
    value: T

    constructor(value: T) {
      this.value = value
    }

    getValue(): T {
      return this.value
    }
  }
  ```
- **预期结果**: 接口类型参数在整个接口声明中可访问

### 4.12 Type Parameter Scope - Function
- **测试场景**: 函数的类型参数作用域
- **测试用例**:
  ```typescript
  function identity<T>(arg: T): T {
    return arg
  }

  let str: string = identity<string>("hello")
  let num: number = identity<number>(42)
  ```
- **预期结果**: 函数类型参数在整个函数声明中可访问

### 4.13 Function/Method Scope
- **测试场景**: 函数/方法作用域
- **测试用例**:
  ```typescript
  function foo(param: number): void {
    let localVar: string = "local"

    console.log(param)     // 可访问参数
    console.log(localVar)  // 可访问局部变量

    if (true) {
      let blockVar: boolean = true
      console.log(localVar)  // 可访问外层变量
    }

    // console.log(blockVar)  // compile-time error: 块外不可访问
  }
  ```
- **预期结果**: 函数参数和局部变量从声明处到函数结束可访问

### 4.14 Block Scope
- **测试场景**: 块级作用域
- **测试用例**:
  ```typescript
  function testBlockScope(): void {
    let x: number = 1

    if (true) {
      let y: number = 2
      console.log(x)  // 可访问外层 x
      console.log(y)  // 可访问块内 y
    }

    console.log(x)  // 可访问
    // console.log(y)  // compile-time error: 块外不可访问
  }
  ```
- **预期结果**: 块级变量从声明处到块结束可访问

### 4.15 Block Scope - 变量声明前访问（应该编译错误）
- **测试场景**: 在声明前访问变量
- **测试用例**:
  ```typescript
  function foo(): void {
    let x = y  // compile-time error - y is not accessible yet
    let y = 1
  }
  ```
- **预期结果**: 编译错误，变量声明前不可访问

### 4.16 Scope Overlapping - 变量遮蔽
- **测试场景**: 内部作用域遮蔽外部作用域
- **测试用例**:
  ```typescript
  let x: number = 10

  function test(): void {
    let x: string = "shadow"
    console.log(x)  // "shadow"，遮蔽外层的 x

    // 无法访问外层的 x
  }

  console.log(x)  // 10，外层的 x
  ```
- **预期结果**: 内部声明遮蔽外部声明，无法访问外部同名实体

### 4.17 Class/Interface/Enum Members - 仅通过点运算符访问
- **测试场景**: 类/接口/枚举成员必须通过实例访问
- **测试用例**:
  ```typescript
  class Person {
    name: string = "Alice"
  }

  let person: Person = new Person()
  console.log(person.name)  // OK

  // console.log(name)  // compile-time error: 不能直接访问

  enum Color {
    Red,
    Green,
    Blue
  }

  console.log(Color.Red)  // OK
  // console.log(Red)  // compile-time error: 不能直接访问
  ```
- **预期结果**: 类/接口/枚举成员必须通过点运算符访问

---

## 5. Accessible 测试

### 5.1 类型名称用于声明
- **测试场景**: 类型名称用于声明变量、常量、参数、字段等
- **测试用例**:
  ```typescript
  class Person {
    name: string = ""
    age: number = 0
  }

  let person: Person = new Person()
  const defaultPerson: Person = new Person()

  function greet(p: Person): void {}

  class Group {
    leader: Person = new Person()
  }
  ```
- **预期结果**: 类型名称可用于各种声明

### 5.2 函数/方法名称用于调用
- **测试场景**: 函数/方法名称用于调用
- **测试用例**:
  ```typescript
  function add(a: number, b: number): number {
    return a + b
  }

  let result: number = add(10, 20)  // 函数名用于调用

  class Calculator {
    multiply(a: number, b: number): number {
      return a * b
    }
  }

  let calc: Calculator = new Calculator()
  let product: number = calc.multiply(5, 6)  // 方法名用于调用
  ```
- **预期结果**: 函数/方法名可用于调用

### 5.3 变量名称用于读写
- **测试场景**: 变量名称用于读取和修改值
- **测试用例**:
  ```typescript
  let counter: number = 0

  console.log(counter)  // 读取
  counter = 10          // 修改
  counter++             // 修改
  ```
- **预期结果**: 变量名可用于读取和修改

### 5.4 导入模块名用于访问导出实体
- **测试场景**: `import * as N` 导入模块名用于访问
- **测试用例**:
  ```typescript
  import * as Utils from "./utils"

  let value: number = Utils.calculate()
  let data: string = Utils.data
  ```
- **预期结果**: 模块名可用于访问导出实体

---

## 6. Type Declarations 测试

### 6.1 类型别名 - 匿名类型命名
- **测试场景**: 为匿名类型提供有意义的名称
- **测试用例**:
  ```typescript
  type Matrix = number[][]
  type Handler = (s: string, no: number) => string
  type Predicate<T> = (x: T) => boolean
  type NullableNumber = number | null

  let matrix: Matrix = [[1, 2], [3, 4]]
  let handler: Handler = (s, no) => s + no
  let pred: Predicate<number> = (x) => x > 0
  let nullable: NullableNumber = null
  ```
- **预期结果**: 类型别名可为匿名类型命名

### 6.2 类型别名 - 简化复杂类型
- **测试场景**: 为复杂类型提供简短名称
- **测试用例**:
  ```typescript
  type Dictionary = Map<string, string>
  type MapOfString<T> = Map<T, string>

  let dict: Dictionary = new Map()
  let strMap: MapOfString<number> = new Map()
  ```
- **预期结果**: 类型别名可简化复杂类型

### 6.3 类型别名 - 不引入新类型
- **测试场景**: 类型别名只是新名称
- **测试用例**:
  ```typescript
  type Vector = number[]

  function max(x: Vector): number {
    let m = x[0]
    for (let v of x)
      if (v > m) m = v
    return m
  }

  let x: Vector = [2, 3, 1]
  console.log(max(x))  // output: 3
  ```
- **预期结果**: 类型别名不改变原类型含义

### 6.4 类型别名 - 递归引用（数组元素类型）
- **测试场景**: 类型别名递归引用作为数组元素类型
- **测试用例**:
  ```typescript
  type A = A[]  // ok, used as element type

  let a: A = [[1, 2], [3, 4]]
  ```
- **预期结果**: 递归引用作为数组元素类型是合法的

### 6.5 类型别名 - 递归引用（类型参数）
- **测试场景**: 类型别名递归引用作为类型参数
- **测试用例**:
  ```typescript
  class C<T> {
    value: T | undefined
  }

  type B = C<B>  // ok, used as a type argument

  let b: B = new C()
  ```
- **预期结果**: 递归引用作为类型参数是合法的

### 6.6 类型别名 - 递归引用（联合类型）
- **测试场景**: 类型别名递归引用在联合类型中
- **测试用例**:
  ```typescript
  type D = string | Array<D>  // ok

  let d: D = "hello"
  let d2: D = ["hello", "world"]
  ```
- **预期结果**: 递归引用在联合类型中是合法的

### 6.7 类型别名 - 不可解析的循环引用（应该编译错误）
- **测试场景**: 类型别名直接或间接循环引用
- **测试用例**:
  ```typescript
  type E = E          // compile-time error
  type F = string | F // compile-time error
  type C<T> = T
  type A = C<A>       // compile-time error
  ```
- **预期结果**: 编译错误，不可解析的循环引用

### 6.8 泛型类型别名 - 递归引用
- **测试场景**: 泛型类型别名递归引用
- **测试用例**:
  ```typescript
  type A<T> = Array<A<T>>  // ok
  type A2<T> = string | Array<A2<T>>  // ok

  let a: A<number> = [[[1, 2]], [[3, 4]]]
  ```
- **预期结果**: 泛型类型别名递归引用合法

### 6.9 泛型类型别名 - 不可解析的循环引用（应该编译错误）
- **测试场景**: 泛型类型别名直接循环引用
- **测试用例**:
  ```typescript
  type A<T> = A<T>  // compile-time error
  ```
- **预期结果**: 编译错误，不可解析的循环引用

### 6.10 泛型类型别名 - 缺少类型参数（应该编译错误）
- **测试场景**: 泛型类型别名使用时缺少类型参数
- **测试用例**:
  ```typescript
  type A<T> = Array<A>  // compile-time error
  ```
- **预期结果**: 编译错误，泛型类型别名需要类型参数

### 6.11 泛型类型别名 - 类型参数使用
- **测试场景**: 类型参数在右侧使用
- **测试用例**:
  ```typescript
  type NodeValue<T> = T | Array<T> | Array<NodeValue<T>>

  let nv1: NodeValue<number> = 10
  let nv2: NodeValue<number> = [1, 2, 3]
  let nv3: NodeValue<number> = [[1, 2], [3, 4]]
  ```
- **预期结果**: 类型参数可在右侧正常使用

### 6.12 类型别名 - 导出未导出的类型（应该编译错误）
- **测试场景**: 导出类型别名引用未导出的类型
- **测试用例**:
  ```typescript
  class B {}
  export type A = B  // compile-time error as B is not exported
  ```
- **预期结果**: 编译错误，不能导出引用未导出类型的类型别名

### 6.13 类型别名 - 类型参数依赖
- **测试场景**: 类型参数依赖另一个类型参数
- **测试用例**:
  ```typescript
  type X<T, S extends T> = T | S

  let x: X<number, number> = 10
  ```
- **预期结果**: 类型参数可以依赖其他类型参数

### 6.14 类型别名 - 类型参数循环依赖（应该编译错误）
- **测试场景**: 类型参数直接或间接依赖自己
- **测试用例**:
  ```typescript
  type X<T extends T> = T  // compile-time error: circular dependency
  type Y<T extends R, R extends T> = T  // compile-time error
  type Z<T extends R, R extends T | undefined> = T  // compile-time error
  ```
- **预期结果**: 编译错误，类型参数循环依赖

---

## 7. Variable and Constant Declarations 测试

### 7.1 Variable Declarations - 显式类型和初始化器
- **测试场景**: 变量声明带显式类型和初始化器
- **测试用例**:
  ```typescript
  let a: number = 6
  let b: number = 1, c: string = "hello"
  ```
- **预期结果**: 变量声明成功

### 7.2 Variable Declarations - 类型推断
- **测试场景**: 变量声明从初始化器推断类型
- **测试用例**:
  ```typescript
  let b = 1  // type 'int' is inferred
  let f = (p: number) => b + p  // lambda type inferred
  ```
- **预期结果**: 类型正确推断

### 7.3 Variable Declarations - 无类型无初始化器（应该编译错误）
- **测试场景**: 变量声明既无类型也无初始化器
- **测试用例**:
  ```typescript
  let x  // compile-time error -- either type or initializer
  ```
- **预期结果**: 编译错误，必须提供类型或初始化器

### 7.4 Variable Declarations - Ambient 变量
- **测试场景**: Ambient 变量必须有类型无初始化器
- **测试用例**:
  ```typescript
  declare let a: number  // ok

  // declare let b = 1  // compile-time error: ambient variable cannot have initializer
  ```
- **预期结果**: Ambient 变量声明正确

### 7.5 Variable Declarations - 默认值初始化
- **测试场景**: 变量使用默认值初始化
- **测试用例**:
  ```typescript
  let a: number  // 使用默认值 0
  let b: string  // 使用默认值 ""

  console.log(a)  // 0
  console.log(b)  // ""
  ```
- **预期结果**: 有默认值的类型自动初始化

### 7.6 Variable Declarations - 赋值前使用
- **测试场景**: 无默认值的变量在赋值前使用
- **测试用例**:
  ```typescript
  function test(): void {
    let arr: number[]  // 数组无默认值
    // console.log(arr)  // compile-time error: 使用前必须赋值

    arr = [1, 2, 3]
    console.log(arr)  // ok
  }
  ```
- **预期结果**: 编译错误，使用前必须赋值

### 7.7 Variable Declarations - 循环依赖初始化（应该编译错误）
- **测试场景**: 变量初始化循环依赖
- **测试用例**:
  ```typescript
  let a = b  // compile-time error: circular dependency
  let b = a
  ```
- **预期结果**: 编译错误，循环依赖

### 7.8 Constant Declarations - 基本用法
- **测试场景**: 常量声明必须带初始化器
- **测试用例**:
  ```typescript
  const a: number = 1
  const b = 1  // int type is inferred
  const c: number = 1, d = 2, e = "hello"
  ```
- **预期结果**: 常量声明成功

### 7.9 Constant Declarations - 无初始化器（应该编译错误）
- **测试场景**: 常量声明无初始化器
- **测试用例**:
  ```typescript
  const x  // compile-time error -- initializer is mandatory
  const y: number  // compile-time error -- initializer is mandatory
  ```
- **预期结果**: 编译错误，常量必须初始化

### 7.10 Constant Declarations - 不可重新赋值
- **测试场景**: 尝试重新赋值常量
- **测试用例**:
  ```typescript
  const PI: number = 3.14
  // PI = 3.14159  // compile-time error
  ```
- **预期结果**: 编译错误，常量不可重新赋值

### 7.11 Constant Declarations - 对象字段可修改
- **测试场景**: 常量对象的字段可修改
- **测试用例**:
  ```typescript
  const person = { name: "Alice", age: 30 }

  person.name = "Bob"  // ok
  person.age = 31      // ok

  // person = { name: "Charlie", age: 40 }  // compile-time error
  ```
- **预期结果**: 对象字段可修改，但常量本身不可重新赋值

### 7.12 Constant Declarations - 数组元素可修改
- **测试场景**: 常量数组的元素可修改
- **测试用例**:
  ```typescript
  const arr = [1, 2, 3]

  arr[0] = 10    // ok
  arr.push(4)    // ok

  // arr = [4, 5, 6]  // compile-time error
  ```
- **预期结果**: 数组元素可修改，但常量本身不可重新赋值

### 7.13 Assignability with Initializer - 类型匹配
- **测试场景**: 初始化器类型与声明的类型匹配
- **测试用例**:
  ```typescript
  let a: number = 10  // ok
  let b: string = "hello"  // ok

  // let c: number = "string"  // compile-time error
  ```
- **预期结果**: 类型匹配则编译通过

### 7.14 Assignability with Initializer - 类型不匹配（应该编译错误）
- **测试场景**: 初始化器类型与声明的类型不匹配
- **测试用例**:
  ```typescript
  let x: number = "string"  // compile-time error
  let y: string = 123  // compile-time error
  ```
- **预期结果**: 编译错误，类型不匹配

### 7.15 Type Inference from Initializer - 字面量类型
- **测试场景**: 变量声明从字面量推断类型（提升为超类型）
- **测试用例**:
  ```typescript
  let a = null                // type of 'a' is null
  let aa = undefined          // type of 'aa' is undefined
  let arr = [null, undefined] // type of 'arr' is (null | undefined)[]
  ```
- **预期结果**: 字面量类型提升为超类型

### 7.16 Type Inference from Initializer - 三元运算符
- **测试场景**: 从三元运算符推断类型
- **测试用例**:
  ```typescript
  function cond(): boolean { return Math.random() < 0.5 }

  let b = cond() ? 1 : 2         // type of 'b' is int
  let c = cond() ? 3 : 3.14      // type of 'c' is int | double
  let d = cond() ? "one" : "two" // type of 'd' is string
  let e = cond() ? 1 : "one"     // type of 'e' is int | string
  ```
- **预期结果**: 三元运算符类型正确推断

### 7.17 Type Inference from Initializer - 三元运算符（编译时可求值）
- **测试场景**: 编译时可求值的三元运算符
- **测试用例**:
  ```typescript
  let c1 = true ? 3 : 3.14      // type of 'c1' is int
  let c2 = false ? 3 : 3.14     // type of 'c2' is double
  let e1 = true ? 1 : "one"     // type of 'e1' is int
  let e2 = false ? 1 : "one"    // type of 'e2' is string
  ```
- **预期结果**: 编译时可求值的三元运算符推断对应分支的类型

### 7.18 Type Inference from Initializer - 常量 vs 变量
- **测试场景**: 常量和变量类型推断的区别
- **测试用例**:
  ```typescript
  function cond(): boolean { return Math.random() < 0.5 }

  let bb = cond() ? 1 : 2        // type of 'bb' is int (变量)
  const cc = cond() ? 1 : 3.14   // type of 'cc' is int | double (常量保留字面量类型)

  const dd = cond() ? "one" : "two"  // type of 'dd' is "one" | "two"
  const ee = cond() ? 1 : "one"      // type of 'ee' is int | "one"
  ```
- **预期结果**: 常量保留字面量类型，变量提升为超类型

### 7.19 Type Inference from Initializer - 对象字面量（应该编译错误）
- **测试场景**: 无法推断对象字面量类型
- **测试用例**:
  ```typescript
  let f = {name: "aa"}  // compile-time error: type unknown
  ```
- **预期结果**: 编译错误，无法推断对象字面量类型

---

## 8. Function Declarations 测试

### 8.1 基本函数声明
- **测试场景**: 声明基本函数
- **测试用例**:
  ```typescript
  function add(a: number, b: number): number {
    return a + b
  }

  let result: number = add(10, 20)
  ```
- **预期结果**: 函数声明成功

### 8.2 泛型函数声明
- **测试场景**: 声明泛型函数
- **测试用例**:
  ```typescript
  function identity<T>(arg: T): T {
    return arg
  }

  let str: string = identity<string>("hello")
  let num: number = identity<number>(42)
  ```
- **预期结果**: 泛型函数声明成功

### 8.3 Native 函数声明
- **测试场景**: 声明 native 函数
- **测试用例**:
  ```typescript
  native function nativeFunc(x: number): string
  ```
- **预期结果**: Native 函数声明成功

### 8.4 Native 函数带函数体（应该编译错误）
- **测试场景**: Native 函数不能有函数体
- **测试用例**:
  ```typescript
  // native function nativeFunc(x: number): string {
  //   return "hello"
  // }  // compile-time error
  ```
- **预期结果**: 编译错误，native 函数不能有函数体

### 8.5 Async 函数声明
- **测试场景**: 声明 async 函数
- **测试用例**:
  ```typescript
  async function fetchData(): Promise<string> {
    return "data"
  }
  ```
- **预期结果**: Async 函数声明成功

---

## 9. Signatures 测试

### 9.1 签名 - 参数和返回类型
- **测试场景**: 函数签名定义参数和返回类型
- **测试用例**:
  ```typescript
  function greet(name: string): string {
    return `Hello, ${name}!`
  }

  function log(message: string): void {
    console.log(message)
  }
  ```
- **预期结果**: 签名正确定义参数和返回类型

### 9.2 签名 - 无参数
- **测试场景**: 函数无参数
- **测试用例**:
  ```typescript
  function getTimestamp(): number {
    return Date.now()
  }
  ```
- **预期结果**: 无参数函数声明成功

---

## 10. Parameter List 测试

### 10.1 必需参数
- **测试场景**: 函数带必需参数
- **测试用例**:
  ```typescript
  function power(base: number, exponent: number): number {
    return Math.pow(base, exponent)
  }

  let result: number = power(2, 3)  // 两个参数都是必需的
  ```
- **预期结果**: 必需参数必须提供

### 10.2 可选参数在必需参数前（应该编译错误）
- **测试场景**: 可选参数在必需参数之前
- **测试用例**:
  ```typescript
  // function foo(x?: number, y: number): void {}  // compile-time error
  ```
- **预期结果**: 编译错误，可选参数不能在必需参数之前

---

## 11. Readonly Parameters 测试

### 11.1 Readonly 数组参数
- **测试场景**: Readonly 数组参数不能修改
- **测试用例**:
  ```typescript
  function foo(array: readonly number[]): number {
    let element = array[0]  // OK, 可以读取
    // array[0] = element    // compile-time error, 不能修改
    return element
  }
  ```
- **预期结果**: Readonly 数组参数不能修改

### 11.2 Readonly 元组参数
- **测试场景**: Readonly 元组参数不能修改
- **测试用例**:
  ```typescript
  function foo(tuple: readonly [number, string]): number {
    let element = tuple[0]  // OK, 可以读取
    // tuple[0] = element    // compile-time error, 不能修改
    return element
  }
  ```
- **预期结果**: Readonly 元组参数不能修改

---

## 12. Optional Parameters 测试

### 12.1 带默认值的可选参数
- **测试场景**: 可选参数带默认值
- **测试用例**:
  ```typescript
  function pair(x: number, y: number = 7): void {
    console.log(x, y)
  }

  pair(1, 2)           // prints: 1 2
  pair(1)              // prints: 1 7
  pair(1, undefined)   // prints: 1 7
  ```
- **预期结果**: 默认值在参数为 undefined 时使用

### 12.2 `?` 语法的可选参数
- **测试场景**: 使用 `?` 语法的可选参数
- **测试用例**:
  ```typescript
  function hello1(name: string | undefined = undefined): void {}
  function hello2(name?: string): void {}

  hello1()         // 'name' is undefined
  hello1("John")   // 'name' is "John"
  hello2()         // 'name' is undefined
  hello2("John")   // 'name' is "John"
  ```
- **预期结果**: `?` 语法等价于 `T | undefined = undefined`

---

## 13. Rest Parameter 测试

### 13.1 Rest 参数 - 数组类型
- **测试场景**: Rest 参数为数组类型
- **测试用例**:
  ```typescript
  function sum(...numbers: number[]): number {
    let res = 0
    for (let n of numbers)
      res += n
    return res
  }

  sum()        // returns 0
  sum(1)       // returns 1
  sum(1, 2, 3) // returns 6
  ```
- **预期结果**: Rest 参数接受任意数量的参数

### 13.2 Rest 参数 - 展开数组
- **测试场景**: 使用展开运算符传递数组
- **测试用例**:
  ```typescript
  function sum(...numbers: number[]): number {
    let res = 0
    for (let n of numbers)
      res += n
    return res
  }

  let x: number[] = [1, 2, 3]
  sum(...x)  // spread an array 'x', returns 6
  ```
- **预期结果**: 数组可以展开传递给 rest 参数

### 13.3 Rest 参数 - 元组类型
- **测试场景**: Rest 参数为元组类型
- **测试用例**:
  ```typescript
  function sum(...numbers: [number, number, number]): number {
    return numbers[0] + numbers[1] + numbers[2]
  }

  sum(1, 2, 3)  // returns 6
  // sum()          // compile-time error: 0 instead of 3
  // sum(1)         // compile-time error: 1 instead of 3
  // sum(1, 2, "a") // compile-time error: wrong type
  ```
- **预期结果**: 元组类型的 rest 参数要求固定数量和类型的参数

### 13.4 Rest 参数 - 展开元组
- **测试场景**: 使用展开运算符传递元组
- **测试用例**:
  ```typescript
  function sum(...numbers: [number, number, number]): number {
    return numbers[0] + numbers[1] + numbers[2]
  }

  let x: [number, number, number] = [1, 2, 3]
  sum(...x)  // spread tuple 'x', returns 6
  ```
- **预期结果**: 元组可以展开传递给 rest 参数

### 13.5 Rest 参数 - FixedArray
- **测试场景**: Rest 参数接受 FixedArray
- **测试用例**:
  ```typescript
  function sum(...numbers: Array<number>): number {
    let res = 0
    for (let n of numbers)
      res += n
    return res
  }

  let x: FixedArray<number> = [1, 2, 3]
  sum(...x)  // spread an fixed-size array 'x', returns 6
  ```
- **预期结果**: FixedArray 可以展开传递给 rest 参数

### 13.6 Rest 参数 - 泛型类型参数
- **测试场景**: Rest 参数为泛型类型参数
- **测试用例**:
  ```typescript
  function sum<T extends Array<number>>(...numbers: T): number {
    let res = 0
    for (let n of numbers)
      res += n
    return res
  }

  sum(1, 2, 3)  // returns 6
  ```
- **预期结果**: 泛型类型参数可以作为 rest 参数

### 13.7 Rest 参数 - Rest 参数后有参数（应该编译错误）
- **测试场景**: Rest 参数后还有参数
- **测试用例**:
  ```typescript
  // function foo(...rest: number[], x: number): void {}  // compile-time error
  ```
- **预期结果**: 编译错误，rest 参数必须是最后一个

### 13.8 Rest 参数 - 非数组/元组类型（应该编译错误）
- **测试场景**: Rest 参数为非数组/元组类型
- **测试用例**:
  ```typescript
  // function foo(...rest: number): void {}  // compile-time error
  ```
- **预期结果**: 编译错误，rest 参数必须是数组或元组类型

### 13.9 Rest 参数 - 创建新数组/元组
- **测试场景**: Rest 参数创建新的数组/元组
- **测试用例**:
  ```typescript
  function rest_array(...array_parameter: number[]): void {
    array_parameter[0] = 1234
    console.log(array_parameter[0])  // 1234
  }

  function rest_tuple(...tuple_parameter: [number, string]): void {
    tuple_parameter[0] = 1234
    console.log(tuple_parameter[0])  // 1234
  }

  const array_argument: number[] = [1, 2, 3, 4]
  const tuple_argument: [number, string] = [1, "234"]

  console.log(array_argument[0], tuple_argument[0])  // 1 1

  rest_array(...array_argument)
  rest_tuple(...tuple_argument)

  console.log(array_argument[0], tuple_argument[0])  // 1 1（原数组未修改）
  ```
- **预期结果**: Rest 参数创建新数组/元组，不影响原数组

### 13.10 可选参数 + Rest 元组
- **测试场景**: 可选参数后跟 rest 元组
- **测试用例**:
  ```typescript
  function g(opt?: [number, string], ...tail: [number, string]): void {
    // ...
  }

  // g()  // CTE - no rest tuple
  // g([1, "str"])  // CTE - no rest tuple
  g([1, "str"], 1, "str")  // OK
  ```
- **预期结果**: 必须显式提供可选和 rest 参数

---

## 14. Shadowing by Parameter 测试

### 14.1 参数遮蔽顶层变量
- **测试场景**: 函数参数遮蔽顶层变量
- **测试用例**:
  ```typescript
  let x: number = 1

  function foo(x: string): void {
    // 'x' refers to the parameter and has type string
    console.log(x)
  }

  class SomeClass {
    method(x: boolean): void {
      // 'x' refers to the method parameter and has type boolean
      console.log(x)
    }
  }

  x++  // 'x' refers to the global variable
  ```
- **预期结果**: 参数遮蔽外部变量

---

## 15. Return Type 测试

### 15.1 显式返回类型
- **测试场景**: 显式指定返回类型
- **测试用例**:
  ```typescript
  function add(a: number, b: number): number {
    return a + b
  }
  ```
- **预期结果**: 显式返回类型正确

### 15.2 Void 返回类型
- **测试场景**: void 返回类型
- **测试用例**:
  ```typescript
  function log(message: string): void {
    console.log(message)
  }

  function foo7(): void {}  // OK: returns undefined value
  let foo8 = (): void => {} // OK: returns undefined value
  ```
- **预期结果**: void 返回类型不需要 return 语句

### 15.3 Undefined 返回类型
- **测试场景**: undefined 返回类型
- **测试用例**:
  ```typescript
  function foo3(): undefined {}  // OK: returns 'undefined' value
  let foo4 = (): undefined => {} // OK: returns 'undefined' value
  ```
- **预期结果**: undefined 返回类型不需要 return 语句

### 15.4 Never 返回类型
- **测试场景**: never 返回类型
- **测试用例**:
  ```typescript
  function fail(message: string): never {
    throw new Error(message)
  }
  ```
- **预期结果**: never 返回类型必须抛出异常或无限循环

### 15.5 Never 返回类型无 throw（应该编译错误）
- **测试场景**: never 返回类型无 throw
- **测试用例**:
  ```typescript
  // function foo5(): never {}  // compile-time error
  // let foo6 = (): never => {} // compile-time error
  ```
- **预期结果**: 编译错误，never 返回类型必须抛出异常

### 15.6 非 void/undefined/never 缺少 return（应该编译错误）
- **测试场景**: 返回类型非 void/undefined/never 但缺少 return
- **测试用例**:
  ```typescript
  // function foo1(): number {}  // compile-time error
  // let foo2 = (): number => {} // compile-time error
  ```
- **预期结果**: 编译错误，非 void/undefined/never 必须有 return

### 15.7 返回类型推断
- **测试场景**: 省略返回类型，从函数体推断
- **测试用例**:
  ```typescript
  function foo9() {}   // OK: return type is void
  let foo10 = () => {} // OK: return type is void
  ```
- **预期结果**: 返回类型推断为 void

### 15.8 This 返回类型
- **测试场景**: 返回 this 类型（仅类实例方法）
- **测试用例**:
  ```typescript
  class Builder {
    private name: string = ""

    setName(name: string): this {
      this.name = name
      return this
    }
  }

  let builder: Builder = new Builder().setName("Alice")
  ```
- **预期结果**: this 返回类型正确用于链式调用

---

## 测试优先级

### P0 - 核心功能（必须测试）
- Names（简单名称、限定名称）
- Declarations（可区分声明、名称冲突检测）
- Scopes（模块级、类级、函数级、块级作用域）
- Variable Declarations（类型注解、初始化器、类型推断）
- Constant Declarations（必需初始化器、不可变引用）
- Function Declarations（基本函数、签名、返回类型）
- Type Alias（类型别名、递归引用）

### P1 - 重要功能（应该测试）
- Function Overloading（函数重载）
- Optional Parameters（可选参数）
- Rest Parameters（Rest 参数）
- Readonly Parameters（只读参数）
- Shadowing（变量遮蔽）
- Type Parameter Scope（类型参数作用域）
- Namespace Scope（命名空间作用域）
- Generic Type Alias（泛型类型别名）

### P2 - 边界情况（可以测试）
- 类型别名循环引用
- 重载等价签名
- 深层嵌套作用域
- 复杂的类型推断
- 大量参数

---

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| Names | 100% |
| Declarations | 100% |
| Scopes | 100% |
| Type Declarations | 100% |
| Variable Declarations | 100% |
| Constant Declarations | 100% |
| Function Declarations | 100% |
| Signatures | 100% |
| Parameter List | 100% |
| Optional Parameters | 100% |
| Rest Parameters | 100% |
| Return Types | 100% |
| Shadowing | 100% |

---

## 关键规则验证

### 规则 1: 声明可区分性
- **规则**: 同一作用域内的声明必须可区分（不同名称或不同签名）
- **测试**: 见 2.1, 2.2, 3.1, 3.2

### 规则 2: 作用域访问
- **规则**: 实体从声明处开始可访问（常量/变量）或整个作用域可访问（其他实体）
- **测试**: 见 4.1, 4.2, 4.14, 4.15

### 规则 3: 变量初始化
- **规则**: 变量必须有类型注解或初始化器，使用前必须初始化
- **测试**: 见 7.2, 7.3, 7.6

### 规则 4: 常量初始化
- **规则**: 常量必须显式初始化，不可重新赋值
- **测试**: 见 7.8, 7.9, 7.10

### 规则 5: 类型别名递归
- **规则**: 类型别名可以递归引用（作为数组元素类型或类型参数），但不能直接循环
- **测试**: 见 6.4, 6.5, 6.7

### 规则 6: Rest 参数
- **规则**: Rest 参数必须是最后一个参数，类型为数组或元组
- **测试**: 见 13.7, 13.8

### 规则 7: 参数遮蔽
- **规则**: 参数可以遮蔽外部作用域的同名变量
- **测试**: 见 14.1

### 规则 8: 返回类型
- **规则**: 非 void/undefined/never 返回类型必须有 return 语句
- **测试**: 见 15.6, 15.7

---

## 注意事项

1. **⚠️ 文档未明确说明的内容**：
   - 复杂的类型推断场景
   - 深层嵌套作用域的性能影响
   - 类型别名的具体限制

2. **测试原则**：
   - 严格遵循 ArkTS 静态类型规范
   - 不假设 TypeScript 特性
   - 所有测试用例必须可编译（除非测试错误场景）
   - 验证所有关键规则

3. **测试工具**：
   - 使用 ArkTS 编译器进行编译测试
   - 使用运行时测试验证行为
   - 使用类型检查工具验证类型推断
   - 使用作用域分析工具验证作用域规则

4. **与 TypeScript 的差异**：
   - ArkTS 不允许变量声明既无类型也无初始化器
   - ArkTS 要求函数参数类型显式声明
   - ArkTS 有更严格的作用域规则
   - ArkTS 不支持某些 TypeScript 宽松规则
