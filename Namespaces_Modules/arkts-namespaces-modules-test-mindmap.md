# ArkTS Namespaces and Modules 测试设计脑图

## 1. Module Declarations 测试

### 1.1 模块基本结构
- **测试场景**: 模块包含四个可选部分
- **测试用例**:
  ```typescript
  // Import directives
  import * as Utils from "./utils"

  // Top-level declarations
  export class MyClass {}

  // Top-level statements
  console.log("Module initialized")

  // Re-export directives
  export * from "./other"
  ```
- **预期结果**: 模块正确包含所有四个可选部分

### 1.2 模块作用域
- **测试场景**: 模块创建自己的作用域
- **测试用例**:
  ```typescript
  // File1.ets
  let moduleVar: number = 10
  function moduleFunc(): void {}

  export let exportedVar: string = "exported"
  export function exportedFunc(): void {}
  ```
- **预期结果**: 未导出的声明仅在模块内可访问

### 1.3 Ambient 和 Non-Ambient 混合（应该编译错误）
- **测试场景**: 模块同时包含 ambient 和 non-ambient 声明
- **测试用例**:
  ```typescript
  declare let x: number
  function main() {}
  // compile-time error: ambient and non-ambient declarations are mixed
  ```
- **预期结果**: 编译错误，不能混合 ambient 和 non-ambient 声明

### 1.4 Ambient 模块无顶层语句（应该编译错误）
- **测试场景**: Ambient 模块包含顶层语句
- **测试用例**:
  ```typescript
  declare let x: number
  console.log("test")  // compile-time error: no top-level statement
  ```
- **预期结果**: 编译错误，ambient 模块不能有顶层语句

### 1.5 标准库使用
- **测试场景**: 模块直接使用标准库
- **测试用例**:
  ```typescript
  function main() {
    console.log("Hello, world!")  // console from standard library
  }
  ```
- **预期结果**: 标准库实体无需导入即可使用

---

## 2. Namespace Declarations 测试

### 2.1 基本命名空间声明
- **测试场景**: 声明包含导出成员的命名空间
- **测试用例**:
  ```typescript
  namespace NS1 {
    export function foo() {}
    export let variable = 1234
    export const constant = 1234
  }

  NS1.foo()
  let v: number = NS1.variable
  ```
- **预期结果**: 命名空间导出的成员可以通过限定名访问

### 2.2 命名空间作用域
- **测试场景**: 命名空间创建自己的作用域
- **测试用例**:
  ```typescript
  namespace NS {
    let privateVar: number = 10  // 未导出

    export function getPrivate(): number {
      return privateVar  // 内部可访问
    }
  }

  // NS.privateVar  // compile-time error: 不可访问
  ```
- **预期结果**: 未导出的成员仅在命名空间内可访问

### 2.3 命名空间初始化语句
- **测试场景**: 命名空间包含顶层初始化语句
- **测试用例**:
  ```typescript
  namespace NS1 {
    export let someVar: string

    // 初始化语句
    someVar = "some string"
    console.log("Init for NS1 done")

    export function bar() {}
  }

  NS1.bar()  // 初始化语句在首次使用前执行
  ```
- **预期结果**: 初始化语句在使用命名空间成员前执行

### 2.4 未使用的命名空间不初始化
- **测试场景**: 未使用的命名空间的初始化语句不执行
- **测试用例**:
  ```typescript
  namespace NS2 {
    export const constant = 1
    // 下面的语句不会执行
    console.log("Init for NS2 done")
    export function bar() {}
  }

  // NS2 的成员从未被使用
  ```
- **预期结果**: 未使用的命名空间的初始化语句不执行

### 2.5 命名空间内非限定访问
- **测试场景**: 命名空间内部访问导出成员
- **测试用例**:
  ```typescript
  namespace NS {
    export let a: number = 1
    let b = 2

    export function foo() {
      let v: number
      v = a       // OK, no qualification
      v = NS.a    // OK, `a` exported
    }

    export function bar() {
      let v: number
      v = b       // OK, no qualification
      // v = NS.b // CTE, `b` not exported
    }
  }
  ```
- **预期结果**: 内部可非限定访问，限定访问要求成员已导出

### 2.6 命名空间外部访问
- **测试场景**: 命名空间外部访问成员
- **测试用例**:
  ```typescript
  namespace NS {
    export let a: number = 1
    let b = 2
  }

  NS.a = 1   // OK,  `NS.a` exported
  // NS.b = 1 // CTE, `NS.b` not exported
  ```
- **预期结果**: 外部只能访问导出的成员

### 2.7 命名空间跨模块使用
- **测试场景**: 命名空间必须在导出后才能跨模块使用
- **测试用例**:
  ```typescript
  // File1.ets
  namespace Space1 {
    export function foo() {}
    export let variable = 1234
    export const constant = 1234
  }
  export namespace Space2 {
    export function foo(p: number) {}
    export let variable = "1234"
  }

  // File2.ets
  import {Space2 as Space1} from "File1"

  // compile-time error - there is no variable or constant called 'constant'
  if (Space1.variable == Space1.constant) {
    Space1.variable = 4321  // type error
  }
  Space1.foo(1234)  // OK
  ```
- **预期结果**: 只有导出的命名空间才能跨模块使用

### 2.8 嵌套命名空间
- **测试场景**: 命名空间嵌套
- **测试用例**:
  ```typescript
  namespace ExternalSpace {
    export function foo() {}
    export let variable = 1234
    export namespace EmbeddedSpace {
      export const constant = 1234
    }
  }

  if (ExternalSpace.variable == ExternalSpace.EmbeddedSpace.constant) {
    ExternalSpace.variable = 4321
  }
  ```
- **预期结果**: 嵌套命名空间正常工作

### 2.9 命名空间合并
- **测试场景**: 同名命名空间合并
- **测试用例**:
  ```typescript
  namespace A {
    export function foo() { console.log("1st A.foo() exported") }
    function bar() {}
    export namespace C {
      export function too() {}
    }
  }

  namespace A {
    export function goo() {
      A.foo()  // calls exported foo()
      foo()    // calls exported foo() as well
      A.C.moo()
    }
  }

  namespace A.C {
    export function moo() {
      too()     // too() accessible
      A.C.too()
    }
  }

  A.goo()
  ```
- **预期结果**: 同名命名空间合并为一个

### 2.10 命名空间合并重复声明（应该编译错误）
- **测试场景**: 合并的命名空间中有重复声明
- **测试用例**:
  ```typescript
  namespace A {
    export function foo() {}
  }

  namespace A {
    // export function foo() {}  // Compile-time error: already defined
  }
  ```
- **预期结果**: 编译错误，重复声明

### 2.11 导出与非导出重名（应该编译错误）
- **测试场景**: 导出和非导出声明同名
- **测试用例**:
  ```typescript
  namespace A {
    export function foo() {}
  }

  namespace A {
    // function foo() {}  // Compile-time error: foo() was already defined as exported
  }
  ```
- **预期结果**: 编译错误，导出和非导出不能重名

### 2.12 命名空间合并初始化器
- **测试场景**: 只能有一个命名空间有初始化器
- **测试用例**:
  ```typescript
  namespace A {
    console.log("Init 1")  // Initializer
    export function foo() {}
  }

  // namespace A {
  //   console.log("Init 2")  // CTE: only one can have initializer
  //   export function bar() {}
  // }
  ```
- **预期结果**: 编译错误，只能有一个初始化器

### 2.13 限定名命名空间（快捷方式）
- **测试场景**: 使用限定名定义嵌套命名空间
- **测试用例**:
  ```typescript
  namespace A.B {
    export function foo() {}
  }

  // 等价于:
  // namespace A {
  //   export namespace B {
  //     export function foo() {}
  //   }
  // }

  A.B.foo()
  ```
- **预期结果**: 限定名方式定义的命名空间正常工作

### 2.14 多级限定名命名空间
- **测试场景**: 多级限定名
- **测试用例**:
  ```typescript
  namespace A.B.C {
    export function foo() {}
  }

  A.B.C.foo()  // Valid, 'B' and 'C' are implicitly exported
  ```
- **预期结果**: 多级限定名的所有层级隐式导出

### 2.15 限定名合并冲突（应该编译错误）
- **测试场景**: 限定名合并时冲突
- **测试用例**:
  ```typescript
  namespace A {
    function foo() {}  // #1
    export namespace B {
      export function foo() {}  // #2
    }
  }

  // namespace A.B {
  //   export function foo() {}  // #3 - CTE: duplicated declaration
  // }
  ```
- **预期结果**: 编译错误，合并时重复声明

### 2.16 Ambient 命名空间
- **测试场景**: Ambient 命名空间在整个模块可访问
- **测试用例**:
  ```typescript
  declare namespace A {
    function foo(): void
    type X = Array<number>
  }

  A.foo()  // Valid at top-level
  function foo() {
    A.foo()  // Valid inside function
  }
  class C {
    method() {
      A.foo()  // Valid inside class
      let x: A.X = []  // Type A.X can be used
    }
  }
  ```
- **预期结果**: Ambient 命名空间在整个模块可访问

---

## 3. Import Directives 测试

### 3.1 Import 指令位置
- **测试场景**: Import 指令必须在其他指令之前
- **测试用例**:
  ```typescript
  import * as Utils from "./utils"

  let x: number = 10  // Non-import declaration

  // import * as Other from "./other"  // CTE: import must be first
  ```
- **预期结果**: Import 指令必须在其他指令之前

### 3.2 模块导入自己（应该编译错误）
- **测试场景**: 模块导入自己
- **测试用例**:
  ```typescript
  // File.ets
  // import * as Self from "./File"  // CTE: module imports itself
  ```
- **预期结果**: 编译错误，模块不能导入自己

### 3.3 绑定实体不可区分（应该编译错误）
- **测试场景**: 导入的实体名称冲突
- **测试用例**:
  ```typescript
  import {foo} from "module1"
  // import {foo} from "module2"  // CTE: foo already in scope
  ```
- **预期结果**: 编译错误，导入的实体必须可区分

---

## 4. Bind All with Qualified Access 测试

### 4.1 导入所有并使用限定名
- **测试场景**: 使用 `import * as N` 导入
- **测试用例**:
  ```typescript
  import * as Math from "math"

  let x = Math.sin(1.0)
  let y = Math.cos(1.0)
  ```
- **预期结果**: 所有导出的实体通过限定名访问

### 4.2 限定访问推荐形式
- **测试场景**: 推荐使用限定访问提高代码可读性
- **测试用例**:
  ```typescript
  import * as Utils from "./utils"

  Utils.formatDate()
  Utils.parseJSON()
  Utils.validateInput()
  ```
- **预期结果**: 明确知道每个函数来自 Utils 模块

---

## 5. Default Import Binding 测试

### 5.1 单个标识符导入默认导出
- **测试场景**: 使用单个标识符导入默认导出
- **测试用例**:
  ```typescript
  // Module 1
  import DefaultClass from "Module 2"

  function foo() {
    let v1 = new DefaultClass()
  }

  // Module 2
  export default class SomeClass {}
  ```
- **预期结果**: 默认导出可以使用任意名称导入

### 5.2 使用 default 关键字导入
- **测试场景**: 使用 `default` 关键字导入
- **测试用例**:
  ```typescript
  import {default as DefaultClass} from "Module 2"

  let v2 = new DefaultClass()
  ```
- **预期结果**: 使用 default 关键字导入默认导出

### 5.3 默认导出在定义时导出
- **测试场景**: 类定义时默认导出
- **测试用例**:
  ```typescript
  // Module 2
  export default class SomeClass {}
  ```
- **预期结果**: 类定义时导出为默认

### 5.4 默认导出在定义后导出
- **测试场景**: 类定义后默认导出
- **测试用例**:
  ```typescript
  // Module 3
  class SomeClass {}
  export default SomeClass
  ```
- **预期结果**: 定义后可以导出为默认

### 5.5 重新导出默认导出
- **测试场景**: 重新导出其他模块的默认导出
- **测试用例**:
  ```typescript
  // Module 4
  export default from "Module 2"
  export {default as SomeClassNewName} from "Module 2"
  ```
- **预期结果**: 默认导出可以重新导出

### 5.6 使用错误形式导入默认导出（应该编译错误）
- **测试场景**: 使用错误形式导入默认导出
- **测试用例**:
  ```typescript
  // Module 2: export default class SomeClass {}

  // Module 1
  // import {SomeClass} from "Module 2"  // CTE: wrong form
  ```
- **预期结果**: 编译错误，必须使用默认导入形式

---

## 6. Selective Binding 测试

### 6.1 选择性导入单个实体
- **测试场景**: 导入单个导出的实体
- **测试用例**:
  ```typescript
  import {sin} from "math"

  let x = sin(1.0)
  ```
- **预期结果**: 导入的实体可以直接使用

### 6.2 选择性导入并重命名
- **测试场景**: 导入时使用别名
- **测试用例**:
  ```typescript
  import {sin as Sine} from "math"

  let x = Sine(1.0)  // OK
  // let y = sin(1.0)  // Error: 'sin' is not accessible
  ```
- **预期结果**: 只有别名可访问，原名不可访问

### 6.3 导入多个实体
- **测试场景**: 一次导入多个实体
- **测试用例**:
  ```typescript
  import {sin, PI} from "math"

  let x = sin(PI)
  ```
- **预期结果**: 多个实体可以一次导入

### 6.4 导入多个实体并部分重命名
- **测试场景**: 部分实体使用别名
- **测试用例**:
  ```typescript
  import {sin as Sine, PI} from "math"

  let x = Sine(PI)
  ```
- **预期结果**: 部分重命名的实体正常工作

### 6.5 导入重载函数
- **测试场景**: 导入重载函数
- **测试用例**:
  ```typescript
  // File1
  export function foo(p: number) {}  // #1
  export function foo(p: string) {}  // #2
  export function fooBoolean(p: Boolean) {}
  export overload foo(foo, fooBoolean)

  function foo() {}  // #3

  // File2
  import {foo} from "File1"  // all exported 'foo' are imported
  foo(5)          // #1 is called
  foo("a string") // #2 is called
  foo(true)       // fooBoolean is called
  // foo()        // compile-time error, #3 is not exported
  ```
- **预期结果**: 所有导出的重载函数都被导入

---

## 7. Import Type Directive 测试

### 7.1 导入类型兼容性
- **测试场景**: Import type 用于类型兼容
- **测试用例**:
  ```typescript
  // module.ets
  console.log("Module initialization code")
  export class Class1 {}

  class Class2 {}
  export type {Class2}

  // MainProgram.ets
  import {Class1} from "./module.ets"
  import type {Class2} from "./module.ets"

  let c1 = new Class1()  // OK
  let c2 = new Class2()  // Compile-time error in TypeScript, OK in ArkTS
  ```
- **预期结果**: ArkTS 不对 import type 做额外语义检查

### 7.2 混合导入和类型导入
- **测试场景**: 混合一般导入和类型导入
- **测试用例**:
  ```typescript
  // module.ets
  class Class1 {}
  class Class2 {}
  export {Class1, type Class2}

  // MainProgram.ets
  import {Class1, type Class2} from "./module.ets"

  let c1 = new Class1()  // OK
  let c2 = new Class2()  // Compile-time error in TypeScript, OK in ArkTS
  ```
- **预期结果**: 混合导入正常工作

### 7.3 Import type 使用 type 修饰符（应该编译错误）
- **测试场景**: Import type 同时使用 type 修饰符
- **测试用例**:
  ```typescript
  // import type {type Class2} from "./module"  // CTE
  ```
- **预期结果**: 编译错误，不能同时使用

---

## 8. Import Path 测试

### 8.1 相对路径导入
- **测试场景**: 使用相对路径导入
- **测试用例**:
  ```typescript
  import * as Utils from "./utils"
  import * as Components from "../components/entry"
  import * as Constants from "./constants/http"
  ```
- **预期结果**: 相对路径相对于导入文件解析

### 8.2 非相对路径导入
- **测试场景**: 使用非相对路径导入
- **测试用例**:
  ```typescript
  import * as Http from "/net/http"
  import * as TreeMap from "std/components/treemap"
  ```
- **预期结果**: 非相对路径根据配置解析

### 8.3 路径使用斜杠
- **测试场景**: 路径使用斜杠而非反斜杠
- **测试用例**:
  ```typescript
  import * as Utils from "./utils/helper"  // OK
  // import * as Utils from ".\\utils\\helper"  // Error: backslash not used
  ```
- **预期结果**: 使用斜杠作为路径分隔符

### 8.4 无扩展名路径
- **测试场景**: 路径不包含文件扩展名
- **测试用例**:
  ```typescript
  import * as Utils from "./utils"  // Compiler appends extension
  ```
- **预期结果**: 编译器自动添加扩展名

### 8.5 模块路径解析失败（应该编译错误）
- **测试场景**: 模块路径无法解析
- **测试用例**:
  ```typescript
  // import * as Utils from "./nonexistent"  // CTE: cannot locate module
  ```
- **预期结果**: 编译错误，无法定位模块

---

## 9. Several Bindings for One Import Path 测试

### 9.1 一个导入指令多个绑定
- **测试场景**: 一个导入指令包含多个绑定
- **测试用例**:
  ```typescript
  import {sin, cos} from "math"

  sin(1.0)
  cos(1.0)
  ```
- **预期结果**: 多个绑定在一条导入指令中

### 9.2 多个导入指令同一路径
- **测试场景**: 多个导入指令导入同一模块
- **测试用例**:
  ```typescript
  import {sin} from "math"
  import {cos} from "math"

  sin(1.0)
  cos(1.0)
  ```
- **预期结果**: 多个导入指令可以导入同一模块

### 9.3 同名多次导入无别名
- **测试场景**: 同名多次导入无别名
- **测试用例**:
  ```typescript
  import {sin, sin} from "math"  // OK, compile-time warning recommended
  ```
- **预期结果**: 允许，建议编译时警告

### 9.4 同名导入无别名和有别名
- **测试场景**: 同名导入一次无别名，一次有别名
- **测试用例**:
  ```typescript
  import {sin} from "math"
  import * as M from "math"

  sin(1.0)  // OK
  M.sin(1.0)  // OK
  ```
- **预期结果**: 两种访问方式都可使用

### 9.5 同名导入使用别名
- **测试场景**: 同名导入使用别名
- **测试用例**:
  ```typescript
  import {sin as Sine} from "math"

  Sine(1.0)  // OK
  // sin(1.0)  // Error: sin is not accessible
  ```
- **预期结果**: 只有别名可访问

### 9.6 同名导入别名和限定访问
- **测试场景**: 同名导入使用别名和限定访问
- **测试用例**:
  ```typescript
  import {sin as Sine} from "math"
  import * as M from "math"

  Sine(1.0)  // OK
  M.sin(1.0)  // OK
  ```
- **预期结果**: 两种方式都可使用

### 9.7 同名导入多个别名
- **测试场景**: 同名导入使用多个别名
- **测试用例**:
  ```typescript
  import {sin as Sine, sin as SIN} from "math"

  Sine(1.0)  // OK
  SIN(1.0)  // OK
  ```
- **预期结果**: 多个别名都可使用，可能警告

---

## 10. Top-Level Declarations 测试

### 10.1 顶层类型声明
- **测试场景**: 顶层 class, interface, enum 声明
- **测试用例**:
  ```typescript
  class MyClass {}
  interface MyInterface {}
  enum MyEnum { A, B, C }
  ```
- **预期结果**: 顶层类型声明成功

### 10.2 顶层变量和常量声明
- **测试场景**: 顶层变量和常量声明
- **测试用例**:
  ```typescript
  let globalVar: number = 10
  const GLOBAL_CONST: string = "constant"
  ```
- **预期结果**: 顶层变量和常量声明成功

### 10.3 顶层函数声明
- **测试场景**: 顶层函数声明
- **测试用例**:
  ```typescript
  function globalFunc(): void {
    console.log("Global function")
  }
  ```
- **预期结果**: 顶层函数声明成功

### 10.4 顶层命名空间声明
- **测试场景**: 顶层命名空间声明
- **测试用例**:
  ```typescript
  namespace GlobalNamespace {
    export function foo() {}
  }
  ```
- **预期结果**: 顶层命名空间声明成功

### 10.5 导出顶层声明
- **测试场景**: 导出顶层声明
- **测试用例**:
  ```typescript
  export class Point {}
  export let Origin = new Point(0, 0)
  export function Distance(p1: Point, p2: Point): number {
    return 0
  }
  ```
- **预期结果**: 导出的顶层声明可在其他模块使用

### 10.6 导出声明使用未导出类型（应该编译错误）
- **测试场景**: 导出声明使用未导出的类型
- **测试用例**:
  ```typescript
  export function foo(p: SomeType): SomeType { return p }
  export let v: SomeType
  export class SomeClass {
    field: SomeType
    foo(p: SomeType): SomeType { return p }
  }
  class SomeType {}  // Not exported
  ```
- **预期结果**: 编译错误，类型必须导出

---

## 11. Exported Declarations 测试

### 11.1 导出修饰符
- **测试场景**: 使用 export 修饰符
- **测试用例**:
  ```typescript
  export class Point {}
  export let Origin = new Point(0, 0)
  export function Distance(p1: Point, p2: Point): number {
    return 0
  }
  ```
- **预期结果**: export 修饰符使声明可导出

### 11.2 默认导出
- **测试场景**: 使用 export default
- **测试用例**:
  ```typescript
  export default let PI = 3.141592653589
  ```
- **预期结果**: 默认导出成功

### 11.3 多个默认导出（应该编译错误）
- **测试场景**: 多个默认导出
- **测试用例**:
  ```typescript
  export default let PI = 3.14
  // export default let E = 2.71  // CTE: only one default export
  ```
- **预期结果**: 编译错误，只能有一个默认导出

### 11.4 默认导出表达式
- **测试场景**: 导出表达式作为默认
- **测试用例**:
  ```typescript
  // File1
  class A {
    foo() {}
  }
  export default new A

  // File2
  import {default as a} from "File1"
  a.foo()  // OK
  // a = new A  // CTE: 'a' is a constant variable
  ```
- **预期结果**: 表达式结果作为匿名常量导出

### 11.5 默认导出表达式不能使用星号导入（应该编译错误）
- **测试场景**: 默认导出表达式使用星号导入
- **测试用例**:
  ```typescript
  // File1: export default new A

  // File3
  // import * as a from "File1"  // CTE: cannot use * for default export
  ```
- **预期结果**: 编译错误，不能使用星号导入默认表达式

---

## 12. Selective Export Directive 测试

### 12.1 选择性导出
- **测试场景**: 使用选择性导出
- **测试用例**:
  ```typescript
  function d1() {}
  function d2() {}
  export {d1, d2 as d3}
  ```
- **预期结果**: 选择性导出声明

### 12.2 选择性导出重命名
- **测试场景**: 导出时重命名
- **测试用例**:
  ```typescript
  function internalFunc() {}
  export {internalFunc as publicFunc}
  ```
- **预期结果**: 导出的名称可在其他模块使用，原名不可访问

### 12.3 选择性导出名称冲突（应该编译错误）
- **测试场景**: 选择性导出名称冲突
- **测试用例**:
  ```typescript
  export function foo() {}
  function bar() {}
  // export {bar as foo}  // CTE: 'foo' is already exported
  ```
- **预期结果**: 编译错误，导出名称冲突

---

## 13. Single Export Directive 测试

### 13.1 单一导出
- **测试场景**: 使用单一导出指令
- **测试用例**:
  ```typescript
  let v = 1
  export v
  ```
- **预期结果**: 使用声明自己的名称导出

### 13.2 默认导出类
- **测试场景**: 默认导出类
- **测试用例**:
  ```typescript
  class A {}
  export default A
  ```
- **预期结果**: 类默认导出

### 13.3 默认导出使用 as default
- **测试场景**: 使用 as default 语法
- **测试用例**:
  ```typescript
  class A {}
  export {A as default}
  ```
- **预期结果**: 使用 as default 语法默认导出

### 13.4 默认导出匿名表达式
- **测试场景**: 默认导出表达式
- **测试用例**:
  ```typescript
  class A {}
  export default new A
  ```
- **预期结果**: 表达式结果作为匿名常量导出

### 13.5 重新导出导入的声明
- **测试场景**: 导出导入的声明
- **测试用例**:
  ```typescript
  import {v} from "some location"
  export v
  ```
- **预期结果**: 重新导出导入的声明

---

## 14. Export Type Directive 测试

### 14.1 导出类型
- **测试场景**: 使用 export type
- **测试用例**:
  ```typescript
  class MyClass {}
  export type {MyClass}
  ```
- **预期结果**: 导出类型用于类型兼容

### 14.2 Export type 使用 type 修饰符（应该编译错误）
- **测试场景**: Export type 中使用 type 修饰符
- **测试用例**:
  ```typescript
  class MyClass {}
  // export type {type MyClass}  // CTE
  ```
- **预期结果**: 编译错误，不能使用 type 修饰符

---

## 15. Re-Export Directive 测试

### 15.1 重新导出所有
- **测试场景**: 重新导出模块的所有导出
- **测试用例**:
  ```typescript
  export * from "path_to_the_module"
  ```
- **预期结果**: 重新导出所有导出

### 15.2 重新导出所有并添加限定符
- **测试场景**: 重新导出所有并添加限定符
- **测试用例**:
  ```typescript
  export * as qualifier from "path_to_the_module"
  ```
- **预期结果**: 重新导出所有，使用限定符访问

### 15.3 重新导出特定声明
- **测试场景**: 重新导出特定声明
- **测试用例**:
  ```typescript
  export {d1, d2 as d3} from "path_to_the_module"
  ```
- **预期结果**: 重新导出特定声明，可重命名

### 15.4 重新导出默认导出
- **测试场景**: 重新导出其他模块的默认导出
- **测试用例**:
  ```typescript
  export {default} from "path_to_the_module"
  export {default as name} from "path_to_the_module"
  ```
- **预期结果**: 重新导出默认导出

### 15.5 重新导出自己（应该编译错误）
- **测试场景**: 重新导出自己的模块
- **测试用例**:
  ```typescript
  // export * from "./current_file"  // CTE: cannot re-export from self
  ```
- **预期结果**: 编译错误，不能重新导出自己

### 15.6 重新导出不可区分（应该编译错误）
- **测试场景**: 重新导出的声明不可区分
- **测试用例**:
  ```typescript
  export function foo() {}
  // export {foo} from "other_module"  // CTE: foo already in scope
  ```
- **预期结果**: 编译错误，声明不可区分

---

## 16. Top-Level Statements 测试

### 16.1 顶层语句序列
- **测试场景**: 模块包含顶层语句
- **测试用例**:
  ```typescript
  console.log("Statement 1")

  function foo() {}

  console.log("Statement 2")

  let a: number = 56

  console.log("Statement 3")
  ```
- **预期结果**: 顶层语句按文本顺序执行

### 16.2 声明和语句的顺序
- **测试场景**: 声明和语句混合
- **测试用例**:
  ```typescript
  // 实际文本
  console.log("Start")
  type A = number | string
  let a: A = 56
  function foo() {
    console.log(a)
  }
  a = "a string"

  // 逻辑顺序：声明提升，语句按文本顺序
  ```
- **预期结果**: 声明提升，语句按文本顺序执行

### 16.3 模块导入时执行顶层语句
- **测试场景**: 导入模块时执行顶层语句
- **测试用例**:
  ```typescript
  // Source file A
  console.log("A.top-level statements")

  // Source file B
  import * as A from "Source file A"
  function main() {
    console.log("B.main")
  }

  // Output: A.top-level statements, B.main
  ```
- **预期结果**: 导入时执行顶层语句

### 16.4 顶层语句作为程序入口
- **测试场景**: 顶层语句作为程序入口
- **测试用例**:
  ```typescript
  console.log("Program starts here")
  ```
- **预期结果**: 顶层语句作为程序入口

### 16.5 顶层语句包含 return（应该编译错误）
- **测试场景**: 顶层语句包含 return
- **测试用例**:
  ```typescript
  // return  // CTE: return not allowed in top-level statements
  ```
- **预期结果**: 编译错误，顶层语句不能包含 return

---

## 17. Standard Library Usage 测试

### 17.1 标准库自动导入
- **测试场景**: 标准库实体自动可用
- **测试用例**:
  ```typescript
  console.log("Hello, world!")  // console from standard library
  ```
- **预期结果**: 标准库实体无需导入

### 17.2 重定义标准库实体（应该编译错误）
- **测试场景**: 重定义标准库实体名称
- **测试用例**:
  ```typescript
  // let console = 5  // CTE: clashes with standard library
  ```
- **预期结果**: 编译错误，不能重定义标准库实体

---

## 18. Program Entry Point 测试

### 18.1 main 函数无参数无返回类型
- **测试场景**: main 函数自动推断返回类型
- **测试用例**:
  ```typescript
  function main() {
    // Return type inferred: 'int' if return, 'void' if no return
  }
  ```
- **预期结果**: main 函数返回类型自动推断

### 18.2 main 函数显式 void 返回类型
- **测试场景**: main 函数显式 void
- **测试用例**:
  ```typescript
  function main(): void {
    // No return required
  }
  ```
- **预期结果**: void 返回类型不需要 return

### 18.3 main 函数显式 int 返回类型
- **测试场景**: main 函数显式 int
- **测试用例**:
  ```typescript
  function main(): int {
    return 0  // return required
  }
  ```
- **预期结果**: int 返回类型需要 return

### 18.4 main 函数错误返回类型（应该编译错误）
- **测试场景**: main 函数错误返回类型
- **测试用例**:
  ```typescript
  // function main(): string {  // CTE: incorrect main signature
  //   return ""
  // }
  ```
- **预期结果**: 编译错误，main 签名不正确

### 18.5 main 函数错误参数（应该编译错误）
- **测试场景**: main 函数错误参数
- **测试用例**:
  ```typescript
  // function main(p: number) {}  // CTE: incorrect main signature
  ```
- **预期结果**: 编译错误，main 签名不正确

### 18.6 main 函数带命令行参数
- **测试场景**: main 函数接受命令行参数
- **测试用例**:
  ```typescript
  function main(cmdLine: string[]) {
    console.log(cmdLine[0])
  }
  ```
- **预期结果**: main 函数可以接受 string[] 参数

### 18.7 顶层语句作为入口点
- **测试场景**: 顶层语句作为程序入口
- **测试用例**:
  ```typescript
  console.log("Hello, world!")
  ```
- **预期结果**: 顶层语句作为程序入口

### 18.8 导出函数作为入口点
- **测试场景**: 导出函数作为入口点
- **测试用例**:
  ```typescript
  export function entry() {}
  export function entry(cmdLine: string[]) {}
  ```
- **预期结果**: 导出函数可以作为入口点

### 18.9 main 函数不能重载
- **测试场景**: main 函数不能重载
- **测试用例**:
  ```typescript
  // function main(): void {}
  // function main(args: string[]): void {}  // CTE: main cannot be overloaded
  ```
- **预期结果**: main 函数不能重载

---

## 测试优先级

### P0 - 核心功能（必须测试）
- Module 基本结构
- Namespace 基本声明和作用域
- Import/Export 基本用法
- 默认导入/导出
- 选择性导入/导出
- 顶层语句

### P1 - 重要功能（应该测试）
- 命名空间合并
- 嵌套命名空间
- Import type / Export type
- 重新导出
- 多个绑定
- 程序入口点

### P2 - 边界情况（可以测试）
- Ambient 命名空间
- 限定名命名空间
- 导入路径解析
- 标准库使用
- 复杂的导出场景

---

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| Module Declarations | 100% |
| Namespace Declarations | 100% |
| Import Directives | 100% |
| Export Directives | 100% |
| Top-Level Declarations | 100% |
| Top-Level Statements | 100% |
| Program Entry Point | 100% |
| Standard Library Usage | 100% |

---

## 关键规则验证

### 规则 1: 模块作用域
- **规则**: 每个模块创建自己的作用域，未导出的声明仅在模块内可访问
- **测试**: 见 1.2, 2.2, 2.6

### 规则 2: 命名空间访问
- **规则**: 导出的命名空间成员需要通过限定名访问
- **测试**: 见 2.1, 2.5, 2.6

### 规则 3: Import 位置
- **规则**: Import 指令必须在其他指令之前
- **测试**: 见 3.1

### 规则 4: 默认导出唯一性
- **规则**: 每个模块只能有一个默认导出
- **测试**: 见 11.3

### 规则 5: 命名空间合并
- **规则**: 同名命名空间合并，不能有重复声明
- **测试**: 见 2.9, 2.10, 2.11

### 规则 6: 导出类型必须导出
- **规则**: 导出声明中使用的类型必须也导出
- **测试**: 见 10.6

### 规则 7: 顶层语句执行顺序
- **规则**: 顶层语句按文本顺序执行，声明提升
- **测试**: 见 16.1, 16.2

### 规则 8: 程序入口点
- **规则**: main 函数签名必须正确，不能重载
- **测试**: 见 18.1-18.9

---

## 注意事项

1. **⚠️ 文档未明确说明的内容**：
   - 限定名命名空间的所有层级隐式导出的完整规则
   - 顶层语句的详细执行语义
   - 复杂的导入/导出场景的歧义处理

2. **测试原则**：
   - 严格遵循 ArkTS 模块和命名空间规范
   - 不假设 TypeScript 特性
   - 所有测试用例必须可编译（除非测试错误场景）
   - 验证所有关键规则

3. **测试工具**：
   - 使用 ArkTS 编译器进行编译测试
   - 使用运行时测试验证模块加载和初始化
   - 使用类型检查工具验证导入/导出的类型
   - 使用模块解析工具验证导入路径

4. **与 TypeScript 的差异**：
   - ArkTS 对 import type / export type 不做额外语义检查
   - ArkTS 不支持某些 TypeScript 的宽松规则
   - ArkTS 对 ambient 声明有更严格的限制
   - ArkTS 的命名空间初始化有惰性执行特性

5. **特殊场景**：
   - Ambient 模块不能有 non-ambient 声明
   - Ambient 命名空间在整个模块可访问
   - 未使用的命名空间的初始化语句不执行
   - 模块不能导入自己
