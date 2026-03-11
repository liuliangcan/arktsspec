# ArkTS Semantics 测试设计脑图

## 1. 基础语义规则测试

### 1.1 独立表达式类型推断
- **测试场景**: 无目标类型上下文中的表达式类型推断
- **测试用例**:
  ```typescript
  function test() {
    1        // 类型为 int
    1.0      // 类型为 number
    [1.0, 2.0]  // 类型为 number[]
    [1, "aa"]   // 类型为 (int | string)
  }
  ```
- **预期结果**: 根据字面量和内容正确推断类型

### 1.2 独立表达式对象字面量错误
- **测试场景**: 对象字面量作为独立表达式（应该编译错误）
- **测试用例**:
  ```typescript
  function test() {
    // { name: "test" }  // compile-time error
  }
  ```
- **预期结果**: 编译错误，对象字面量不能作为独立表达式

## 2. 赋值类上下文测试

### 2.1 显式类型变量的赋值
- **测试场景**: 带显式类型的变量赋值
- **测试用例**:
  ```typescript
  function foo(x: string, y: string) {
    x = y  // OK，进行可赋值性检查
  }
  ```
- **预期结果**: 进行类型可赋值性检查

### 2.2 隐式类型推断的赋值
- **测试场景**: 右侧表达式类型从左侧推断
- **测试用例**:
  ```typescript
  function foo(x: int, y: double[]) {
    x = 1        // OK，'1' 的类型从 x 推断为 int
    y = [1, 2]   // OK，数组字面量被评估为 [1.0, 2.0]
  }
  ```
- **预期结果**: 自动推断右侧表达式类型

## 3. 变量初始化上下文测试

### 3.1 显式类型初始化
- **测试场景**: 显式类型注解的变量初始化
- **测试用例**:
  ```typescript
  function foo(x: int) {
    let y = x  // y 的类型为 int
  }
  ```
- **预期结果**: 使用右侧表达式本身的类型

### 3.2 隐式类型初始化
- **测试场景**: 无类型注解的变量初始化
- **测试用例**:
  ```typescript
  function foo() {
    let x = 1      // x 的类型为 int（1 的默认类型）
    let y = [1, 2] // y 的类型为 number[]
  }
  ```
- **预期结果**: 按独立表达式规则推断类型

## 4. 数值运算符上下文测试

### 4.1 byte 和 short 的自增/自减
- **测试场景**: byte 和 short 类型的自增/自减运算
- **测试用例**:
  ```typescript
  let b: byte = 10
  let s: short = 100

  b++    // 不进行 widening
  ++b
  s--    // 不进行 widening
  --s
  ```
- **预期结果**: byte 和 short 在自增/自减时保持原类型

### 4.2 数值运算的 widening
- **测试场景**: 其他数值运算的自动 widening
- **测试用例**:
  ```typescript
  let b: byte = 10
  let s: short = 100

  let sum1 = b + 1    // 自动 widening 为 int
  let sum2 = s * 2    // 自动 widening 为 int
  ```
- **预期结果**: 数值运算至少 widening 到 int

### 4.3 赋值运算符的 widening
- **测试场景**: 赋值运算符的类型处理
- **测试用例**:
  ```typescript
  let b: byte = 10
  b += 1  // 自动 widening
  ```
- **预期结果**: 赋值运算符按二元运算符规则处理

## 5. 字符串运算符上下文测试

### 5.1 字符串连接
- **测试场景**: 字符串 '+' 运算符的类型转换
- **测试用例**:
  ```typescript
  let s: string = "hello"
  let n: number = 123

  let result = s + n  // result 的类型为 string
  console.log(result) // "hello123"
  ```
- **预期结果**: 非字符串操作数转换为字符串

### 5.2 多个字符串连接
- **测试场景**: 多个值的字符串连接
- **测试用例**:
  ```typescript
  let a: number = 1
  let b: boolean = true

  let result = a + " is " + b + " value"
  // "1 is true value"
  ```
- **预期结果**: 所有操作数转换为字符串并连接

## 6. 类型参数语义测试

### 6.1 类型参数约束不被使用
- **测试场景**: 类型参数约束在赋值上下文中不被使用
- **测试用例**:
  ```typescript
  class C<T extends number> {
    constructor(x: T) {}
  }

  new C(1)  // compile-time error
  ```
- **预期结果**: 编译错误，'1' 被推断为 int，不是 number 的子类型

### 6.2 显式类型参数
- **测试场景**: 使用显式类型参数解决推断问题
- **测试用例**:
  ```typescript
  class C<T extends number> {
    constructor(x: T) {}
  }

  new C<number>(1)  // OK
  ```
- **预期结果**: 编译通过，显式指定类型参数

### 6.3 目标类型为类型参数
- **测试场景**: 表达式目标类型为类型参数时的推断
- **测试用例**:
  ```typescript
  function foo<T>(x: T) {
    let y = x  // y 的类型按独立表达式推断
  }
  ```
- **预期结果**: 表达式按独立表达式规则推断类型

## 7. 子类型关系测试

### 7.1 基本子类型关系
- **测试场景**: 类的继承实现子类型关系
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  let b: Base = new Derived()  // OK，Derived<:Base
  ```
- **预期结果**: 子类实例可以赋值给父类引用

### 7.2 数组类型的子类型关系（不成立）
- **测试场景**: 数组类型的子类型关系
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  let ab: Array<Base> = [new Base()]
  let ad: Array<Derived> = [new Derived()]

  ab = ad  // compile-time error
  ```
- **预期结果**: 数组类型之间不存在子类型关系

### 7.3 元组类型的子类型关系（不成立）
- **测试场景**: 元组类型的子类型关系
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  let tb: [Base, Base] = [new Base(), new Base()]
  let td: [Derived, Derived] = [new Derived(), new Derived()]

  tb = td  // compile-time error
  ```
- **预期结果**: 元组类型之间不存在子类型关系

## 8. 非泛型类和接口的子类型测试

### 8.1 类继承的子类型关系
- **测试场景**: 通过 extends 子句建立子类型关系
- **测试用例**:
  ```typescript
  class T {}
  class S extends T {}

  function foo(t: T) {
    foo(new T())   // 使用 T
    foo(new S())   // 使用 S (S<:T)
  }
  ```
- **预期结果**: S 是 T 的直接子类型

### 8.2 隐式继承 Object
- **测试场景**: 无 extends 子句的类自动继承 Object
- **测试用例**:
  ```typescript
  class S {}

  function foo(o: Object) {
    foo(new Object())  // 使用 Object
    foo(new S())      // 使用 S (S<:Object)
  }
  ```
- **预期结果**: 所有类都是 Object 的子类型

### 8.3 实现接口的子类型关系
- **测试场景**: 通过 implements 子句建立子类型关系
- **测试用例**:
  ```typescript
  interface T {}
  class S implements T {}

  function foo(t: T) {
    foo(new S())  // S 实现了 T
  }
  ```
- **预期结果**: 实现接口的类是接口的子类型

## 9. 泛型类和接口的子类型测试

### 9.1 泛型类型参数的子类型关系
- **测试场景**: 泛型类型的子类型关系
- **测试用例**:
  ```typescript
  class G<T> {}

  let ga: G<Base> = new G<Derived>()  // compile-time error
  ```
- **预期结果**: 泛型类型参数不保持子类型关系

### 9.2 泛型接口的实现子类型关系
- **测试场景**: 泛型接口的实现
- **测试用例**:
  ```typescript
  interface I<T> {}
  class C<T> implements I<T> {}
  ```
- **预期结果**: 实现泛型接口的类是子类型

## 10. 字面类型的子类型测试

### 10.1 数值字面类型的子类型关系
- **测试场景**: 数值字面类型的子类型关系
- **测试用例**:
  ```typescript
  let x: 1 = 1        // OK
  let y: number = 1   // OK，1<:number
  ```
- **预期结果**: 字面类型是其基础类型的子类型

### 10.2 字符串字面类型的子类型关系
- **测试场景**: 字符串字面类型的子类型关系
- **测试用例**:
  ```typescript
  let s: "hello" = "hello"  // OK
  let t: string = "hello"   // OK，"hello"<:string
  ```
- **预期结果**: 字符串字面类型是 string 的子类型

### 10.3 布尔字面类型的子类型关系
- **测试场景**: 布尔字面类型的子类型关系
- **测试用例**:
  ```typescript
  let t: true = true    // OK
  let b: boolean = true  // OK，true<:boolean
  ```
- **预期结果**: 布尔字面类型是 boolean 的子类型

## 11. 元组类型的子类型测试

### 11.1 元组类型的等同性
- **测试场景**: 元组类型的子类型关系基于等同性
- **测试用例**:
  ```typescript
  let t1: [string, number] = ["a", 1]
  let t2: [string, number] = t1  // OK，等同类型
  let t3: [number, string] = t1  // compile-time error
  ```
- **预期结果**: 只有等同的元组类型才互为子类型

### 11.2 元组类型的协变性和逆变性
- **测试场景**: 元组类型的变异
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  let t1: [Derived] = [new Derived()]
  let t2: [Base] = t1  // OK，协变
  ```
- **预期结果**: 元组元素类型可以协变

## 12. 联合类型的子类型测试

### 12.1 联合类型的子类型关系
- **测试场景**: 联合类型的子类型关系
- **测试用例**:
  ```typescript
  type U = string | number

  let u: U = "hello"   // OK
  let u2: U = 123     // OK
  ```
- **预期结果**: 联合类型的成员类型都是联合类型的子类型

### 12.2 联合类型的排序和去重
- **测试场景**: 联合类型的内部处理
- **测试用例**:
  ```typescript
  type U1 = string | number
  type U2 = number | string

  let t1: U1 = "test"
  let t2: U2 = t1  // OK，联合类型相同
  ```
- **预期结果**: 相同成员的联合类型视为等同

## 13. 函数类型的子类型测试

### 13.1 函数类型的协变性（返回类型）
- **测试场景**: 函数返回类型的协变性
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  let f1: () => Base = (): Derived => new Derived()  // OK
  ```
- **预期结果**: 返回类型可以协变

### 13.2 函数类型的逆变性（参数类型）
- **测试场景**: 函数参数类型的逆变性
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  let f1: (p: Derived) => Base = (p: Base) => new Base()  // OK
  ```
- **预期结果**: 参数类型可以逆变

### 13.3 函数类型的参数数量
- **测试场景**: 函数参数数量的要求
- **测试用例**:
  ```typescript
  let f1: (p: Base, n: number) => Base = (p: Base) => new Base()  // OK
  let f2: () => Base = (p: Base, n: number) => new Base()        // compile-time error
  ```
- **预期结果**: 子类型可以有不多的参数

## 14. 固定大小数组类型的子类型测试

### 14.1 固定大小数组的协变性
- **测试场景**: 固定大小数组类型的协变性
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  let x: FixedArray<string> = ["aa", "bb", "cc"]
  let y: FixedArray<Object> = x  // OK，string<:Object
  x = y  // compile-time error
  ```
- **预期结果**: 固定大小数组可以协变，但有运行时检查

### 14.2 固定大小数组的运行时错误
- **测试场景**: 固定大小数组的运行时类型检查
- **测试用例**:
  ```typescript
  class C {}
  class D extends C {}

  function foo(ca: FixedArray<C>) {
    ca[0] = new C()  // 如果 ca 实际是 FixedArray<D>，会产生 ArrayStoreError
  }

  let da: FixedArray<D> = [new D()]
  foo(da)  // 运行时错误
  ```
- **预期结果**: 运行时检查确保类型安全

## 15. 交集类型的子类型测试

### 15.1 交集类型的子类型关系
- **测试场景**: 交集类型的子类型规则
- **测试用例**:
  ```typescript
  type I = Base & Interface1
  let i: I = new Derived()  // 如果 Derived 同时是 Base 和 Interface1 的子类型
  ```
- **预期结果**: 交集类型的成员都是其子类型

### 15.2 交集类型的超类型关系
- **测试场景**: 类型作为交集类型的超类型
- **测试用例**:
  ```typescript
  type I = Base & Interface1

  let t: Base = new Derived()  // 如果 Derived 实现了 Interface1
  ```
- **预期结果**: 同时满足所有交集成员的类型是超类型

## 16. 差异类型的子类型测试

### 16.1 差异类型的子类型规则
- **测试场景**: 差异类型的子类型关系
- **测试用例**:
  ```typescript
  type D = number - string

  let d: D = 123  // OK，number 是 D 的子类型
  ```
- **预期结果**: 差异类型基于第一个类型的子类型关系

### 16.2 差异类型的超类型规则
- **测试场景**: 类型作为差异类型的超类型
- **测试用例**:
  ```typescript
  type D = number - string

  let t: number = 123  // 如果 t 与 string 无交集
  ```
- **预期结果**: 无交集的类型是差异类型的超类型

## 17. 类型等同性测试

### 17.1 数组类型的等同性
- **测试场景**: 不同数组语法表示的等同性
- **测试用例**:
  ```typescript
  type A1 = string[]
  type A2 = Array<string>

  let a1: A1 = ["a", "b"]
  let a2: A2 = a1  // OK，等同类型
  ```
- **预期结果**: 数组的不同语法表示等同类型

### 17.2 元组类型的等同性
- **测试场景**: 元组类型的等同性检查
- **测试用例**:
  ```typescript
  let t1: [string, number] = ["a", 1]
  let t2: [string, number] = t1  // OK，长度相同，类型相同
  let t3: [number, string] = t1  // compile-time error
  ```
- **预期结果**: 元组类型长度和对应位置类型相同才等同

### 17.3 联合类型的等同性
- **测试场景**: 联合类型的成员排序和去重
- **测试用例**:
  ```typescript
  type U1 = string | number
  type U2 = number | string

  let u1: U1 = "test"
  let u2: U2 = u1  // OK，等同的联合类型
  ```
- **预期结果**: 相同成员的联合类型等同

### 17.4 类型别名的不创建新类型
- **测试场景**: 类型别名不创建新类型
- **测试用例**:
  ```typescript
  type MyString = string

  let s1: string = "hello"
  let s2: MyString = s1  // OK，别名与基础类型等同
  ```
- **预期结果**: 类型别名与其基础类型等同

## 18. 可赋值性测试

### 18.1 子类型的可赋值性
- **测试场景**: 子类型向父类型的赋值
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  let b: Base = new Derived()  // OK，Derived<:Base
  ```
- **预期结果**: 子类型可以赋值给父类型

### 18.2 隐式转换的可赋值性
- **测试场景**: 带隐式转换的可赋值性
- **测试用例**:
  ```typescript
  let n: number = 1
  let s: string = n.toString()  // OK，有隐式转换
  ```
- **预期结果**: 有隐式转换的类型可赋值

### 18.3 可赋值性的不对称性
- **测试场景**: 可赋值性的不对称关系
- **测试用例**:
  ```typescript
  let n: number = 1
  let s: string = "hello"

  // n = s  // compile-time error
  // s = n  // compile-time error
  ```
- **预期结果**: 可赋值性关系不对称

## 19. 不变性、协变性和逆变性测试

### 19.1 协变性示例
- **测试场景**: 函数返回类型的协变性
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  // 协变性：返回类型可以使用更具体的类型
  override method_two(p: Derived): Derived {}  // OK，Derived<:Base
  ```
- **预期结果**: 返回类型可以协变

### 19.2 逆变性示例
- **测试场景**: 函数参数类型的逆变性
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  // 逆变性：参数类型可以使用更一般的类型
  override method_three(p: Base): Derived {}  // OK，Base>Derived
  ```
- **预期结果**: 参数类型可以逆变

### 19.3 不变性示例
- **测试场景**: 参数类型和返回类型不变
- **测试用例**:
  ```typescript
  // 不变性：参数类型和返回类型保持不变
  override method_one(p: Base): Base {}  // OK，保持原类型
  ```
- **预期结果**: 不变性保持原类型不变

### 19.4 禁止的协变性（参数类型）
- **测试场景**: 禁止参数类型的协变性
- **测试用例**:
  ```typescript
  // 协变性对于参数类型被禁止
  // override method_one(p: Derived): Base {}  // compile-time error
  ```
- **预期结果**: 编译错误，参数类型不能协变

### 19.5 禁止的逆变性（返回类型）
- **测试场景**: 禁止返回类型的逆变性
- **测试用例**:
  ```typescript
  // 逆变性对于返回类型被禁止
  // override method_three(p: Derived): Base {}  // compile-time error
  ```
- **预期结果**: 编译错误，返回类型不能逆变

## 20. 调用参数兼容性测试

### 20.1 展开表达式的线性化
- **测试场景**: 数组字面量展开表达式的处理
- **测试用例**:
  ```typescript
  function call(...p: Object[]) {}
  call(...[1, "str", true], ...[123])  // 展开为 call(1, "str", true, 123)
  ```
- **预期结果**: 展开表达式被线性化处理

### 20.2 常规参数的兼容性检查
- **测试场景**: 从左到右的参数兼容性检查
- **测试用例**:
  ```typescript
  function foo(p: Object) {
    foo(1)  // OK，number<:Object
  }
  ```
- **预期结果**: 逐个检查参数的可赋值性

### 20.3 Rest 数组参数的处理
- **测试场景**: rest 数组参数的展开处理
- **测试用例**:
  ```typescript
  function foo4(...p: number[]) {
    foo4(1, ...[2, 3])  // p 变为 [1, 2, 3]
  }
  ```
- **预期结果**: 展开数组元素到参数列表

### 20.4 Rest 元组参数的处理
- **测试场景**: rest 元组参数的类型匹配
- **测试用例**:
  ```typescript
  function foo32(...p: [number, string]) {
    foo32(...[1, "111"])  // 1 匹配 number，"111" 匹配 string
  }
  ```
- **预期结果**: 元组元素按位置类型匹配

### 20.5 可选参数的处理
- **测试场景**: 可选参数的兼容性
- **测试用例**:
  ```typescript
  let foo: (x?: number, y?: string) => void = (): void => {}  // OK
  foo = (p?: number): void => {}                             // OK
  foo = (p1?: number, p2?: string): void => {}               // OK
  foo = (p: number): void => {}                              // compile-time error
  ```
- **预期结果**: 可选参数的正确处理

## 21. 类型推断测试

### 21.1 数值字面量的类型推断
- **测试场景**: 数值字面量的默认类型推断
- **测试用例**:
  ```typescript
  let n = 1      // 类型为 int
  let f = 1.0    // 类型为 double
  let big = 1n   // 类型为 bigint
  ```
- **预期结果**: 数值字面量推断为默认类型

### 21.2 数值字面量的类型提升
- **测试场景**: 数值字面量的类型提升规则
- **测试用例**:
  ```typescript
  function cond(): boolean { return Math.random() < 0.5 }

  let b = cond() ? 1 : 2         // 类型为 int
  let c = cond() ? 3 : 3.14      // 类型为 int | double
  let d = cond() ? 1 : "one"     // 类型为 int | string
  ```
- **预期结果**: 条件表达式的类型正确推断

### 21.3 编译时可求值的条件表达式
- **测试场景**: 编译时可求值的条件表达式
- **测试用例**:
  ```typescript
  let c1 = true ? 3 : 3.14      // 类型为 int
  let c2 = false ? 3 : 3.14     // 类型为 double
  ```
- **预期结果**: 编译时确定具体分支的类型

### 21.4 常量和变量的类型推断差异
- **测试场景**: 常量和变量的类型推断差异
- **测试用例**:
  ```typescript
  function cond(): boolean { return Math.random() < 0.5 }

  let bb = cond() ? 1 : 2        // 变量，类型为 int
  const cc = cond() ? 1 : 3.14   // 常量，类型为 int | double
  ```
- **预期结果**: 常量保留字面量类型，变量提升为超类型

### 21.5 返回类型推断
- **测试场景**: 函数返回类型的推断
- **测试用例**:
  ```typescript
  function foo9() {}   // 返回类型为 void
  let foo10 = () => {} // 返回类型为 void
  ```
- **预期结果**: 无显式返回类型时推断为 void

## 22. 函数重载测试

### 22.1 函数重载的声明
- **测试场景**: 声明函数重载
- **测试用例**:
  ```typescript
  function foo(x: number): number
  function foo(x: string): string
  function foo(x: number | string): number | string {
    return x
  }
  ```
- **预期结果**: 多个函数签名声明

### 22.2 重载解析的优先级
- **测试场景**: 重载解析时的优先级
- **测试用例**:
  ```typescript
  function foo(x: number): number
  function foo(x: string): string

  let n = foo(1)     // 调用第一个重载
  let s = foo("a")   // 调用第二个重载
  ```
- **预期结果**: 最具体的匹配优先

### 22.3 重载等价性检查
- **测试场景**: 重载签名的等价性检查
- **测试用例**:
  ```typescript
  // function foo(x: number): number
  // function foo(y: number): number  // compile-time error，重载等价
  ```
- **预期结果**: 编译错误，重载签名等价

### 22.4 隐式函数重载
- **测试场景**: 函数的隐式重载
- **测试用例**:
  ```typescript
  function foo<T>(x: T): T
  function foo<T>(x: T[]): T[]
  ```
- **预期结果**: 泛型函数的隐式重载

### 22.5 重载集的构建
- **测试场景**: 构建函数的重载集
- **测试用例**:
  ```typescript
  class MyClass {
    static method(x: number): number
    static method(x: string): string

    method(x: number): number
    method(x: string): string

    constructor(x: number)
    constructor(x: string)
  }
  ```
- **预期结果**: 为静态方法、实例方法和构造器分别构建重载集

## 23. 覆盖测试

### 23.1 方法覆盖的基本规则
- **测试场景**: 子类覆盖父类方法
- **测试用例**:
  ```typescript
  class Base {
    method(p: Base): Base {}
  }

  class Derived extends Base {
    override method(p: Base): Base {}  // OK，签名覆盖兼容
  }
  ```
- **预期结果**: 方法签名覆盖兼容

### 23.2 协变返回类型
- **测试场景**: 覆盖方法的协变返回类型
- **测试用例**:
  ```typescript
  class Base {
    method(): Base {}
  }

  class Derived extends Base {
    override method(): Derived {}  // OK，Derived<:Base
  }
  ```
- **预期结果**: 返回类型可以协变

### 23.3 逆变参数类型
- **测试场景**: 覆盖方法的逆变参数类型
- **测试用例**:
  ```typescript
  class Base {
    method(p: Derived): Base {}
  }

  class Derived extends Base {
    override method(p: Base): Base {}  // OK，Base>Derived
  }
  ```
- **预期结果**: 参数类型可以逆变

### 23.4 覆盖兼容性检查
- **测试场景**: 覆盖签号的兼容性检查
- **测试用例**:
  ```typescript
  // Base 中：
  // method(p: Derived): Base {}

  // Derived 中：
  // override method(p: Base): Base {}  // OK
  // override method(p: Derived): Base {}  // compile-time error
  ```
- **预期结果**: 参数类型必须逆变，返回类型必须协变

## 24. 类型擦除测试

### 24.1 泛型类型的类型擦除
- **测试场景**: 泛型类型的运行时类型擦除
- **测试用例**:
  ```typescript
  class Box<T> {
    value: T
  }

  let box1: Box<number> = new Box()
  let box2: Box<string> = new Box()

  // 运行时 box1 和 box2 都是 Box 类型
  ```
- **预期结果**: 泛型类型在运行时被擦除

### 24.2 泛型方法的类型擦除
- **测试场景**: 泛型方法的类型擦除
- **测试用例**:
  ```typescript
  function identity<T>(x: T): T {
    return x
  }

  // 运行时 identity 方法不保持类型参数
  ```
- **预期结果**: 泛型方法在运行时被擦除

### 24.3 数组类型的类型擦除
- **测试场景**: 数组类型的类型擦除
- **测试用例**:
  ```typescript
  let arr1: number[] = [1, 2, 3]
  let arr2: string[] = ["a", "b", "c"]

  // 运行时都是数组类型，类型信息丢失
  ```
- **预期结果**: 数组类型的类型信息在运行时擦除

## 25. 智能转换测试

### 25.1 条件语句中的智能转换
- **测试场景**: 条件语句中的类型智能转换
- **测试用例**:
  ```typescript
  function process(value: string | number) {
    if (typeof value === "string") {
      // value 被智能转换为 string
      console.log(value.length)
    } else {
      // value 被智能转换为 number
      console.log(value + 1)
    }
  }
  ```
- **预期结果**: 在条件分支中正确推断类型

### 25.2 null 检查的智能转换
- **测试场景**: null 检查的智能转换
- **测试用例**:
  ```typescript
  function process(value: string | null) {
    if (value !== null) {
      // value 被智能转换为 string
      console.log(value.toUpperCase())
    }
  }
  ```
- **预期结果**: 非 null 检查后转换为具体类型

### 25.3 instanceof 检查的智能转换
- **测试场景**: instanceof 检查的智能转换
- **测试用例**:
  ```typescript
  class Animal {}
  class Dog extends Animal {}

  function process(animal: Animal) {
    if (animal instanceof Dog) {
      // animal 被智能转换为 Dog
      console.log(animal.bark())
    }
  }
  ```
- **预期结果**: instanceof 检查后转换为子类型

### 25.4 赋值后的智能转换
- **测试场景**: 赋值操作后的智能转换
- **测试用例**:
  ```typescript
  function process() {
    let value: string | number
    value = "hello"
    // value 被智能转换为 string
    console.log(value.length)
  }
  ```
- **预期结果**: 赋值后推断为具体类型

## 26. 静态初始化测试

### 26.1 静态字段的初始化
- **测试场景**: 静态字段的初始化顺序
- **测试用例**:
  ```typescript
  class StaticInit {
    static field1: string = "field1"
    static field2: string = StaticInit.field1
  }
  ```
- **预期结果**: 静态字段按声明顺序初始化

### 26.2 静态初始化块
- **测试场景**: 静态初始化块的执行
- **测试用例**:
  ```typescript
  class StaticInit {
    static field1: string
    static field2: string

    static {
      this.field1 = "initialized"
      this.field2 = this.field1
    }
  }
  ```
- **预期结果**: 静态初始化块在类加载时执行

### 26.3 静态初始化的安全性
- **测试场景**: 静态初始化的安全性检查
- **测试用例**:
  ```typescript
  class Circular {
    static self1: Circular = new Circular()
    static self2: Circular = Circular.self1
  }
  ```
- **预期结果**: 处理静态初始化的循环依赖

## 测试优先级

### P0 - 核心功能（必须测试）
- 独立表达式类型推断
- 赋值类上下文的类型推断
- 子类型关系（类继承、接口实现）
- 数值和字符串运算符的上下文规则
- 类型参数的语义规则

### P1 - 重要功能（应该测试）
- 函数类型的协变性和逆变性
- 固定大小数组的子类型规则
- 函数重载和覆盖
- 类型推断（数值字面量、条件表达式）
- 智能转换机制

### P2 - 边界情况（可以测试）
- 交集类型和差异类型的子类型关系
- 复杂的类型推断场景
- 静态初始化的边界情况
- 类型擦除的详细行为
- 深层嵌套的智能转换

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| 基础语义规则 | 100% |
| 类型推断规则 | 100% |
| 子类型关系 | 100% |
| 可赋值性 | 100% |
| 变异性规则 | 100% |
| 函数重载 | 100% |
| 方法覆盖 | 100% |
| 类型擦除 | 100% |
| 智能转换 | 100% |
| 静态初始化 | 100% |

## 关键规则验证

### 规则 1: 独立表达式类型推断
- **规则**: 无目标类型时按独立表达式规则推断
- **测试**: 见 1.1, 1.2

### 规则 2: 赋值类上下文的类型推断
- **规则**: 右侧表达式类型从左侧推断或按独立表达式规则
- **测试**: 见 2.1, 2.2

### 规则 3: 数值运算的 widening
- **规则**: byte 和 short 在大多数运算中自动 widening 到 int
- **测试**: 见 4.1, 4.2

### 规则 4: 子类型关系的传递性
- **规则**: 子类型关系是传递的（A<:B 且 B<:C ⇒ A<:C）
- **测试**: 见 7.1, 8.1

### 规则 5: 函数类型的变异性
- **规则**: 返回类型协变，参数类型逆变
- **测试**: 见 13.1, 13.2

### 规则 6: 类型推断的保守性
- **规则**: 类型推断采用保守策略，避免过度推断
- **测试**: 见 21.1, 21.2

### 规则 7: 智能转换的控制流分析
- **规则**: 基于控制流分析进行智能类型转换
- **测试**: 见 25.1, 25.2

## 注意事项

1. **⚠️ 类型系统的复杂性**:
   - 子类型关系涉及多种类型（类、接口、泛型、联合等）
   - 需要区分类型等同性和子类型关系
   - 数组和元组的子类型规则不同

2. **⚠️ 类型推断的局限性**:
   - 类型推断不是万能的，有时需要显式类型注解
   - 复杂的表达式可能需要分步推断
   - 条件表达式的类型推断有其特殊规则

3. **⚠️ 变异性的正确使用**:
   - 协变性适用于返回类型
   - 逆变性适用于参数类型
   - 不变性适用于不可变数据结构

4. **⚠️ 运行时与编译时的差异**:
   - 泛型类型在运行时被擦除
   - 固定大小数组有运行时类型检查
   - 智能转换仅存在于编译时

5. **⚠️ 性能考虑**:
   - 复杂的类型推断可能影响编译性能
   - 深层的控制流分析可能增加编译时间
   - 需要在类型安全性和性能之间平衡