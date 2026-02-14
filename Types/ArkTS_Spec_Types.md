# ArkTS Spec Chapter 3 — Types
## 3.2 类型分类
### 3.2.1 值类型（Value Types）
#### 3.2.1.1 Numeric
#### 3.2.1.2 Boolean
#### 3.2.1.3 Char
#### 3.2.1.4 Enum
### 3.2.2 引用类型（Reference Types）
#### 3.2.2.1 Class
#### 3.2.2.2 Interface
#### 3.2.2.3 Array
#### 3.2.2.4 Object
### 3.2.3 函数类型（Function Types）
### 3.2.4 Union 类型
### 3.2.5 Tuple 类型
### 3.2.6 Literal 类型
### 3.2.7 特殊类型
#### 3.2.7.1 any
#### 3.2.7.2 unknown
#### 3.2.7.3 void
#### 3.2.7.4 never
#### 3.2.7.5 null / undefined
## 3.3 类型声明
### 3.3.1 内建类型
### 3.3.2 Class 声明
### 3.3.3 Interface 声明
### 3.3.4 Enum 声明
### 3.3.5 Type Alias
### 3.3.6 作用域与限定名
## 3.4 可赋值性（Assignability）
### 3.4.1 Identity 赋值
### 3.4.2 Widening 赋值
### 3.4.3 Narrowing 赋值
### 3.4.4 子类型赋值
### 3.4.5 Union 赋值
### 3.4.6 never 赋值
### 3.4.7 readonly 赋值
## 3.5 类型转换（Conversions）
### 3.5.1 隐式数值转换
### 3.5.2 显式类型转换（cast）
### 3.5.3 浮点 → 整数
### 3.5.4 数值 → bigint
### 3.5.5 boolean 转换限制
### 3.5.6 非法转换检测
## 3.6 值类型（Value Types）
### 3.6.1 数值类型（Numeric）
#### 3.6.1.1 byte / short / int / long
##### 边界值
###### byte（All signed 8-bit integers (−2^7 to 2^7 − 1)）: -128, -1, 0, 1, 127
###### short （All signed 16-bit integers (−2^15 to 2^15 − 1)）: -32768, -1, 0, 1, 32767
* 不同类型的边界值相加、相减、相乘、相除、取余
###### int (All signed 32-bit integers (−2^31 to 2^31 − 1)): -2147483648, -1, 0, 1, 2147483647
* 不同类型的边界值相加、相减、相乘、相除、取余
###### long (All signed 64-bit integers (−2^63 to 2^63 − 1)): -9223372036854775808, -1, 0, 1, 9223372036854775807
* 不同类型的边界值相加、相减、相乘、相除、取余
###### bigint (All integers with no limits)
##### 组合测试
###### byte+short, int+long, long+bigint
#### 3.6.1.2 float / double / number
##### Double.MIN_VALUE / Number.MIN_VALUE  Double.MAX_VALUE / Number.MAX_VALUE
##### float: (The set of all IEEE 7543 32-bit floating-point numbers)
##### double: (The set of all IEEE 754 64-bit floating-point numbers)
#### 3.6.1.3 bigint
#### 3.6.1.4 widening 链
##### byte->int/float/double/long/short
##### int->long double float
##### float -> double
##### long -> double float
##### short ->int long double float
##### xxx ->bigint
#### 3.6.1.5 混合运算类型推断
##### 不同类型的边界值相加、相减、相乘、相除、取余
#### 3.6.1.6 bigint 禁止隐式转换
### 3.6.2 整数类型（Integer Types and Operations）
#### byte / short / int / long
##### 边界值
###### byte（All signed 8-bit integers (−2^7 to 2^7 − 1)）: -128, -1, 0, 1, 127
###### short （All signed 16-bit integers (−2^15 to 2^15 − 1)）: -32768, -1, 0, 1, 32767
* 不同类型的边界值相加、相减、相乘、相除、取余
###### int (All signed 32-bit integers (−2^31 to 2^31 − 1)): -2147483648, -1, 0, 1, 2147483647
* 不同类型的边界值相加、相减、相乘、相除、取余
###### long (All signed 64-bit integers (−2^63 to 2^63 − 1)): -9223372036854775808, -1, 0, 1, 9223372036854775807
* 不同类型的边界值相加、相减、相乘、相除、取余
###### bigint (All integers with no limits)
##### 组合测试
###### byte+short, int+long, long+bigint
#### 算数运算：+、-、*、/、 %、 ++、 --、 除零异常
#### 位运算：<<、>>、 ~、| 、&、^、三元运算 ？ : 、
#### 标准库构造常量：let max = Int.MAX_VALUE                                    let min = Int.MIN_VALUE
### 3.6.3 浮点类型（Floating-Point Types and Operations）
#### float / double / number
##### Double.MIN_VALUE / Number.MIN_VALUE  Double.MAX_VALUE / Number.MAX_VALUE
##### float: (The set of all IEEE 7543 32-bit floating-point numbers)
##### double: (The set of all IEEE 754 64-bit floating-point numbers)
#### IEEE 754 行为
##### NaN：产生场景（0/0）及运算传递性（NaN参与运算必得NaN）
##### Infinity：正负无穷的产生（溢出）与比较
##### 有符号零：+0.0 与 -0.0 的处理
#### 算数运算：+、-、*、/、 %、 ++、 --、 除零异常
#### 位运算：<<、>>、 ~、| 、&、^、三元运算 ？ : 、
#### float vs double
#### 转整数规则
### 3.6.4 boolean
#### 逻辑运算：7.27章节 、 ！、&、^、 | 、&& 、|| 、
#### 短路运算
#### 三元运算：？：
#### 字符串拼接 ：+
### 3.6.5 char（参考17.1章节）
#### 32-bit unicode point
##### let a: char = c'a'  
      let b: char = c'中'  
      let c: char = c'\\u{10FFFF}' // 最大合法 Unicode   
      // let x: char = c'\\u{110000}' 
      // compile-time error（超过 Unicode 上限）
#### 字符字面量语法
##### 普通字符
###### let a: char = c'A' let b: char = c'0'
##### 转义字符
###### let newline: char = c'\\n' let tab: char = c'\\t' let quote: char = c'\\'' let backslash: char = c'\\\\'
##### 16进制转义
###### let del: char = c'\\x7F'
##### unicode转义
###### let zero: char = c'\\u0000' let chinese: char = c'\\u4E2D'
#### 默认构造
##### let a = new char let b: char b = c'a'
#### 相等运算
##### ==
###### let a: char = c'a' let b: char = c'a' console.log(a == b) // true
##### ===
###### let a: char = c'b' let b: char = c'b' console.log(a === b) // true
##### ！==、！===
###### let a: char = c'a' let b: char = c'b' console.log(a != b) // true console.log(a !== b) // true
#### 运算
##### 关系运算（禁止）
###### char vs char ❌
* let a: char = c'a' let b: char = c'b' // a < b // compile-time error
###### char vs number ❌
* let a: char = c'a' let n: number = 97 // a > n // compile-time error
##### char 与其他类型比较规则
###### char vs number（编译期报错）
* let a: char = c'a' let n: number = 1 // a == n // compile-time error
###### 联合类型中的合法比较
* let u: char | number u = c'x' let a: char = c'x' u == a // OK（当前是 char）
###### 联合类型运行时错误
* let u: char | number let a: char = c'x' u = 1.0 u == a // runtime error（number vs char）
##### 非法运算（应报错）
###### 算术运算 ❌ let a: char = c'a' // let x = a + 1 // compile-time error  位运算 ❌ let a: char = c'a' // let x = a << 1 // compile-time error  逻辑运算 ❌ let a: char = c'a' // let x = a && true // compile-time error
###### char 不能隐式转换为 number
* let a: char = c'a' // let n: number = a // compile-time error
###### char 与字符串拼接（应报错）
* let c1: char = c'a' // let s = "letter=" + c1 // compile-time error（char ≠ string）
##### char数组
###### let arr: char[] = [c'a', c'b', c'c'] console.log(arr[0])
### 3.6.6 Enumerations （参考11章节）
#### 枚举定义
##### 最简单整数枚举 enum Color { Red, Green, Blue }  let c: Color = Color.Red
##### const enum（语义等同普通 enum） const enum Size { Small, Medium, Large } let s: Size = Size.Small
#### 底层值
##### int、 long、string
##### 不允许混合： enum E { A = 1, B = "x" } // 编译错误
#### 枚举成员类型
##### 枚举成员的类型不是 number / string，而是 enum 自身类型
###### enum Color { Red, Green } let x = Color.Red // 类型是 Color
##### 隐式转换
###### enum Color { Red = 5 } let n: int = Color.Red // 允许
###### enum Command { Open = "fopen" } let s: string = Command.Open
#### 支持的操作
##### 转字符串（值）
###### enum Color { Red, Green = 10, Blue } let c = Color.Green c.toString() // "10"
##### 通过值反查名字
###### enum Color { Red, Green = 10, Blue } let c = Color.Green console.log(Color[c]) // "Green"
##### 多个成员值相同的优先级
###### enum E { One = 1, one = 1, oNe = 1 } E.fromValue(1).getName() // "oNe"
##### 同值枚举成员优先级（后定义优先）
###### enum E { A = 1, B = 1, C = 1 } console.log(E[E.fromValue(1)]) // "C"
##### Flags 位运算枚举
###### enum Flags { Read = 1, Write = 2, ReadWrite = Read | Write } let f: Flags = Flags.ReadWrite
##### 枚举比较
###### enum Color { Red, Green } let a = Color.Red let b = Color.Green console.log(a == b) // false
##### 导出枚举
###### export enum Color { Red, Green } 外部使用： import { Color } from "./mod" let c = Color.Red
##### 枚举数组
###### enum Color { Red, Green } let arr: Color[] = [Color.Red, Color.Green]
##### switch 场景
###### enum Color { Red, Green } function f(c: Color) {   switch (c) {     case Color.Red: break     case Color.Green: break   } }
#### 类型安全
## 3.7 引用类型Reference Types
### class type
#### 见 Type Object（3.9） and Classes （第9章）
### interface type
#### Interfaces（第10章）
### array type（3.16）
#### 可变长度数组
##### 基本语义
###### let a: number[] = [1,2,3] let b: Array<number> = [1,2,3] // 类型完全相同
###### 构造器（标准库） let a = new Array<number>() a.push(1)
##### 元素访问
###### let a: number[] = [10,20,30]  let x = a[0] // 10  a[1] = 99  索引必须是整数类型 // let y = a[1.5] // ❌ 浮点索引错误
##### length 属性读取
###### let a: number[] = [1,2,3] let len: number = a.length
###### ArkTS 允许 缩短数组，但有严格限制
* 合法：缩短数组
  * let a: number[] = [0,1,2,3,4] a.length = 3 console.log(a) // [0,1,2]
* 非法：设置为更大值 ❌
  * let a: number[] = [1,2,3] // a.length = 10 // ❌ 编译期或运行期错误
* 非法：负数 ❌
  * let a: number[] = [1,2,3] // a.length = -1 // ❌
* 非法：非整数 ❌
  * let a: number[] = [1,2,3] // a.length = 2.5 // ❌
##### 越界访问
###### let a: number[] = [10,20] let x = a[1] // OK // let y = a[2] // 运行期错误
##### 数组是引用类型 let a: number[] = [1,2,3] let b = a b[0] = 99 console.log(a[0]) // 99，同一数组
#### readonly 数组
##### 基本只读语义
###### let x: readonly number[] = [1,2,3] // x[0] = 5 // ❌ 编译错误
##### length 也不可修改
##### 两种写法等价
###### let a: readonly number[] = [1,2] let b: ReadonlyArray<number> = [1,2] // 等价
#### 固定数组fixed array（17.2章节）
##### 基本语义
###### 声明
* let a: FixedArray<number> = [1, 2, 3]
###### 元素访问
* let a: FixedArray<number> = [10, 20, 30] let x = a[1] // 20 a[2] = 99 // 允许修改元素
###### length属性
* let a: FixedArray<number> = [1,2,3] let len = a.length // 3
* 长度不可修改
###### 越界访问 RTE
##### 与 Resizable Array 不兼容
###### Fixed → Resizable ❌
* let f: FixedArray<number> = [1,2,3] // let r: number[] = f // ❌
###### Resizable → Fixed ❌
* let r: number[] = [1,2,3] // let f: FixedArray<number> = r // ❌
###### 函数参数不兼容
* function foo(a: FixedArray<number>, b: number[]) {   // a = b // ❌   // b = a // ❌ }
##### FixedArray 没有数组方法
###### let a: FixedArray<number> = [1,2,3] // a.push(4) // ❌ 不存在方法 // a.pop() // ❌ // a.splice() // ❌
##### 类型参数限制
###### T 不能是类型参数
* function foo<T>() {   // let a: FixedArray<T> = [1,2,3] // ❌ 编译错误 }
##### 引用语义（不是值拷贝）
###### let a: FixedArray<number> = [1,2,3] let b = a b[0] = 99 console.log(a[0]) // 99
### tuple types
#### tuple声明
##### 普通 Tuple 声明 let t: [number, string] = [1, "hello"]
###### ✔ 元素数量 = 类型数量 ✔ 顺序必须一致
##### 多类型 Tuple let t: [number, number, string, boolean, Object] =   [6, 7, "abc", true, 42]
##### 空 Tuple（兼容 TS） let e: [] = []
##### 注：元素类型要匹配、元素数量
#### 索引访问
##### 正确访问 let t: [number, string] = [10, "abc"] let n: number = t[0] let s: string = t[1]
##### 索引必须整数类型 let t: [number, string] = [1, "a"] let i: int = 0 let v = t[i] // ❌ compile-time error（必须常量表达式）
##### 越界访问： let t: [number, string] = [1, "a"] // let v = t[2] // compile-time error
#### Tuple 没有 length 属性 Tuple 不能用于普通数组循环
#### Tuple 与 Object 兼容性
##### let t: [number, string] = [1, "a"] let o: Object = t // ✅ allowed
#### readonly tuple
##### 声明：let t: readonly [number, string] = [1, "a"]
##### 禁止修改元素：
###### // t[0] = 42 // compile-time error
##### 禁止通过函数修改：
###### function f(x: [number, string]) {   x[0] = 1 } let t: readonly [number, string] = [1, "a"] // f(t) // compile-time error
#### Tuple 嵌套
##### let t: [number, [string, boolean]] = [1, ["a", true]]
### function type
#### 基础函数类型语法
##### 基本函数类型 let op: (x: number, y: number) => number
##### 作为参数类型 function evaluate(f: (x: number, y: number) => number) {}
##### 使用 type alias type BinaryOp = (x: number, y: number) => number let op: BinaryOp
#### 参数规则：
##### 普通参数 let f: (a: number, b: string) => void
##### 可选参数（?）
###### 规则： ✔ 一旦某个参数是可选的，后面所有参数都必须是可选的 type F = (x?: number, y?: string) => void // ✅
###### 非法：必选参数在可选参数后 ❌ // type Bad = (x?: number, y: string) => void // compile-time error
###### 可选参数实际类型 = T | undefined function f(p1?: number, p2: number | undefined) {   p1 = p2 // OK   p2 = p1 // OK }
##### 函数类型赋值兼容性（参数个数）
###### 忽略参数是允许的 type F = (x?: number, y?: string) => void let foo: F = (): void => {} // ✅
###### 少参数但仍满足调用约束 let foo: F foo = (p?: number): void => {} // ✅
###### 非法：会破坏“可零参数调用”能力 ❌ // let foo: F = (p: number): void => {}  // compile-time error
###### 非法：前面必选、后面可选，但整体不允许 0 参数调用 ❌ // let foo: F = (p1: number, p2?: string): void => {}  // compile-time error
##### Rest参数
###### 正确声明 let f: (...args: number[]) => void
###### Rest 参数必须是最后一个 // let f: (...args: number[], x: number) => void // ❌ compile-time error
##### 返回值类型检查
###### 正确返回 let f: () => number = () => 42
###### 返回类型不匹配 ❌ // let f: () => number = () => "wrong" // compile-time error
##### 函数类型 vs 普通函数
###### function add(x: number, y: number): number {   return x + y } let op: (x: number, y: number) => number = add // ✅
##### Type Function 特殊规则
###### Function 是所有函数类型的超接口
* function foo(n: number) {} let f: Function = foo
###### Function 类型不能直接调用 ❌
* // f(1) // compile-time error
###### 必须使用 unsafeCall
* f.unsafeCall(3.14) // ✅ 正确调用
###### 参数错误 → 运行时错误
* f.unsafeCall() // runtime error
###### Function.name 属性
* 普通函数名
  * function foo() {} let f: Function = foo console.log(f.name) // "foo"
* 类静态方法名
  * class A {   static sm() {} } console.log(A.sm.name) // "sm"
* 实例方法名
  * class A {   m() {} } console.log(new A().m.name) // "m"
* Lambda 赋给变量 → 变量名
  * let x: Function = (): void => {} console.log(x.name) // "x" let y = x console.log(y.name) // "x"
* 匿名 lambda 直接传递
  * console.log((():void=>{}).name) // ""
##### 函数类型 + Type Alias 组合测试
###### type Handler = (msg: string) => void let h: Handler = (m: string) => {   console.log(m) }
### union type
#### 基础语法
##### 简单联合类型 type Result = "Done" | "Not done" let r: Result = "Done" r = "Not done" // r = "Other" // ❌ compile-time error
##### 类类型联合 class Cat { meow() {} } class Dog { bark() {} } type Animal = Cat | Dog let a: Animal = new Cat() a = new Dog()
##### 包含基础类型 type Mixed = number | string | boolean let v: Mixed = 42 v = "hello" v = true
##### 非法联合类型声明
###### 循环引用 ❌ // type A = B | number // type B = A | string // compile-time error
###### 函数类型未加括号 ❌ // type Bad = string | () => string | number // compile-time error
###### 正确：函数类型加括号 type Good1 = string | (() => string) | number type Good2 = string | (() => string | number)
##### 类型收窄（Type Narrowing）
###### class Cat { meow() {} } class Dog { bark() {} } type Animal = Cat | Dog let a: Animal = new Cat() if (a instanceof Cat) {   a.meow() // 类型收窄为 Cat }
###### 使用 as 强制转换 let a: Animal = new Dog() let d: Dog = a as Dog d.bark()
#### 联合类型的公共成员访问规则
##### 共有字段（类型一致）✅
###### class A { n = 1 } class B { n = 2 } let u: A | B = new A() let x = u.n // OK
##### 共有方法（签名一致）✅
###### class A { foo() {} } class B { foo() {} } let u: A | B = new A() u.foo() // OK
##### 字段类型不同 ❌
###### class A { s = "hi" } class B { s = 123 } let u: A | B = new A() // u.s // compile-time error
##### 方法签名不同 ❌
###### class A { goo(n: number) {} } class B { goo() {} } let u: A | B = new A() // u.goo() // compile-time error
##### 静态成员不能通过联合访问 ❌
###### class A { static foo() {} } class B { static foo() {} } type AB = A | B // AB.foo() // compile-time error
##### 存在重载的方法 ❌
###### class C {   foo(a: number): void {}   foo(a: string): void {} } class D {   foo(a: number): void {} } function test(x: C | D) {   // x.foo(1) // compile-time error }
#### 联合类型 + 字面量类型
##### type BMW_ModelCode = "325" | "530" | "735" let code: BMW_ModelCode = "325" if (code == "325") {   code = "530" }
#### 联合类型归一化（Normalization）
##### 嵌套联合展开 type T = (number | string) | boolean // 归一化为 number | string | boolean
##### 类型别名展开 type A = number type B = string type C = A | B // → number | string
##### 重复类型消除 type T = number | number // → number
##### readonly 优先 type T = number[] | readonly number[] // → readonly number[]
##### string 吞并字符串字面量 type T = "hello" | string | number // → string | number
##### never 被移除 type T = number | never // → number
##### 继承关系不会被折叠 class Base {} class Derived extends Base {} type T = Base | Derived // 不归一化，保持原样
#### Keyof 联合相关（Keyof Types）
##### 基本 keyof
###### class A {   field: number   method() {} } type Keys = keyof A // "field" | "method" let k: Keys = "field" // k = "other" // ❌
##### 空类 → never
###### class Empty {} type K = keyof Empty // never
##### 非类/接口使用 keyof ❌
###### // type Bad = keyof number // compile-time error
#### 联合类型 + 枚举
##### enum StringEnum { One = "One", Two = "Two" } type U = string | StringEnum // 会被归一化为 string
### literal type
#### 支持的 Literal Types 种类
##### String Literal Type
###### et a: "hello" = "hello" // a = "world" // ❌ compile-time error
##### null
###### let b: null = null // b = undefined // ❌ // b = 0 // ❌
##### undefined
###### let c: undefined = undefined // c = null // ❌ // c = 1 // ❌
#### 字面量类型作为函数参数
#### String Literal Type 的运算行为
##### 拼接运算
###### let s0: "abc" = "abc" let s1: string = s0 + s0 // 结果类型是 string
##### 赋值给 string
###### let lit: "hello" = "hello" let normal: string = lit // ✅ 字面量类型是 string 的子类型
##### 反向赋值 ❌
###### let normal: string = "hello" // let lit: "hello" = normal // ❌ 可能是别的字符串
#### 字面量类型与联合类型
##### 字符串字面量类型联合
###### type Direction = "left" | "right" | "up" | "down" let d: Direction = "left" // d = "forward" // ❌
##### 与string联合会被归一化
###### type T = "hello" | string // 归一化后是 string let v: T = "anything"
### type Any
#### a predefined type which is the supertype of all types.
#### 基本类型 ->Any   let a ： Any =  1
### type String
### type bigint
#### Bigint 字面量
##### 153n // bigint literal 1_153n // bigint literal-153n // negative bigint literal 0xBAD_3n // bigint literal in hexadecimal notation
#### 标准库 class BigInt
##### let b1: bigint = new BigInt(5) // for Typescript compatibility let b2: bigint = 123n
### type never
#### never 的基本性质 没有任何实例  不存在任何值属于 never 可赋值给任意类型  never 是所有类型的子类型 不能从其他类型赋值  任何实际值都不能赋给 never
##### never 不能被实例化
##### never 可以赋值给任何类型
### type null
### type void undefined (3.11)
#### function foo<T>(p: T): T { return p }  type F1<T> = () => T  const f1: F1<void> = (): void => {}  const f2: F1<void> = () => {} // cte  const f3: F1<void> = (): undefined => { return undefined }  arktest.assertTrue(f1 instanceof F1<void>)  arktest.assertTrue(f2 instanceof F1<void>)  arktest.assertTrue(f3 instanceof F1<void>)
#### type A1<T> = T[]  type A2<T> = Array<T>  const arr1: A1<void> = [undefined]  const arr2: A2<void> = [undefined, undefined]  arktest.assertEQ(arr1[0], undefined)  //cte  arktest.assertEQ(arr2[0], undefined)  // cte
#### function main() {      let func: undefined = (() => {})();   // cte     arktest.assertEQ(func, undefined);  }  // cte
### type parameters
## Default Values for Types 默认值
### value type 类型有默认值
#### 类型	默认值 number	0 byte	0 short	0 int	0 long	0 float	+0.0 double	+0.0 char	'\\u0000' boolean	false
#### undefined 及其所有父类型有默认值 let a: undefined let b: void let c: Any console.log(a, b, c) // undefined undefined undefined
### 没有默认值的类型
#### 引用类型 ❌ class A {} let a: A // console.log(a) // ❌ 编译错误：未初始化
#### string ❌ let s: string // console.log(s) // ❌ 无默认值
#### 枚举类型 ❌ enum E { A, B } let e: E // console.log(e) // ❌ 无默认值
#### 数组 ❌ let arr: number[] // console.log(arr) // ❌ 无默认值
#### FixedArray ❌ let f: FixedArray<number> // console.log(f) // ❌ 无默认值
#### Tuple ❌ let t: [number, string] // console.log(t) // ❌ 无默认值
#### 泛型类型参数 ❌ function foo<T>() {   let x: T   // console.log(x) // ❌ 无默认值 }
### 类成员默认值行为
#### Value Type 成员自动初始化
##### class A {   n: number   b: boolean } let a = new A() console.log(a.n, a.b) // 0 false
#### undefined 兼容类型成员
##### class A {   x: string | undefined } let a = new A() console.log(a.x) // undefined
#### 引用类型成员不会自动 new
##### class B {} class A {   b: B } let a = new A() // console.log(a.b) // ❌ 未初始化
