# ArkTS Enumerations 测试设计脑图

## 1. 基本枚举声明测试

### 1.1 简单枚举声明（无显式基类型）
- **测试场景**: 声明最基本的枚举类型
- **测试用例**:
  ```typescript
  enum Color { Red, Green, Blue }

  let c: Color = Color.Red
  console.log(c)  // 输出 0
  ```
- **预期结果**: 枚举声明成功，默认基类型为 int，成员从 0 开始递增

### 1.2 带显式初始化的枚举
- **测试场景**: 为枚举成员显式赋值
- **测试用例**:
  ```typescript
  enum Status { Pending = 0, Active = 1, Completed = 2 }

  let s: Status = Status.Active
  console.log(s)  // 输出 1
  ```
- **预期结果**: 成员使用显式指定的值

### 1.3 混合初始化模式
- **测试场景**: 部分成员显式初始化，部分自动递增
- **测试用例**:
  ```typescript
  enum Mixed { A = 5, B, C, D = 10, E }

  let m: Mixed = Mixed.B  // 输出 6
  let n: Mixed = Mixed.E  // 输出 11
  ```
- **预期结果**: 未显式初始化的成员在前一成员基础上 +1

### 1.4 空枚举
- **测试场景**: 声明空枚举（兼容性特性）
- **测试用例**:
  ```typescript
  enum Empty {}
  ```
- **预期结果**: 空枚举声明成功（编译通过）

### 1.5 枚举成员名称唯一性（应该编译错误）
- **测试场景**: 声明同名枚举成员
- **测试用例**:
  ```typescript
  // enum Duplicate { A = 5, A = 77 }  // compile-time error
  ```
- **预期结果**: 编译错误，枚举成员名称必须唯一

### 1.6 相同值的枚举成员
- **测试场景**: 不同成员可以有相同值
- **测试用例**:
  ```typescript
  enum ValueDup { A = 5, B = 5 }

  let vd1: ValueDup = ValueDup.A
  let vd2: ValueDup = ValueDup.B
  console.log(vd1 === vd2)  // 输出 true
  ```
- **预期结果**: 不同成员可以有相同值

## 2. 枚举基类型测试

### 2.1 自动推断基类型为 int
- **测试场景**: 无显式初始化时推断为 int
- **测试用例**:
  ```typescript
  enum AutoInt { A, B, C }

  let ai: AutoInt = AutoInt.A
  console.log(ai + 1)  // 输出 1
  ```
- **预期结果**: 基类型为 int，可以进行数值运算

### 2.2 自动推断基类型为 int（显式初始化）
- **测试场景**: 所有初始化器都是 int 类型
- **测试用例**:
  ```typescript
  enum ExplicitInt { A = 0, B = 1, C = 2 }

  let ei: ExplicitInt = ExplicitInt.B
  console.log(ei * 2)  // 输出 2
  ```
- **预期结果**: 基类型推断为 int

### 2.3 自动推断基类型为 string
- **测试场景**: 所有初始化器都是 string 类型
- **测试用例**:
  enum StringEnum { A = "hello", B = "world" }

  let se: StringEnum = StringEnum.A
  console.log(se + " there")  // 输出 "hello there"
  ```
- **预期结果**: 基类型推断为 string

### 2.4 混合类型推断错误（应该编译错误）
- **测试场景**: 同时包含 int 和 string 初始化器
- **测试用例**:
  ```typescript
  // enum MixedType { A, B = "hello" }      // compile-time error
  // enum MixedType2 { A = 5, B = "hello" } // compile-time error
  ```
- **预期结果**: 编译错误，基类型无法推断

## 3. 显式基类型测试

### 3.1 声明显式 int 基类型
- **测试场景**: 显式指定 int 为基类型
- **测试用例**:
  ```typescript
  enum IntEnum: int { A = 0, B = 1, C = 2 }

  let ie: IntEnum = IntEnum.B
  console.log(ie + 1)  // 输出 2
  ```
- **预期结果**: 正确使用显式 int 基类型

### 3.2 声明显式 string 基类型
- **测试场景**: 显式指定 string 为基类型
- **测试用例**:
  ```typescript
  enum StringEnum: string { A = "open", B = "close" }

  let se: StringEnum = StringEnum.A
  console.log(se.length)  // 输出 4
  ```
- **预期结果**: 正确使用显式 string 基类型

### 3.3 声明显式数值基类型（double）
- **测试场景**: 显式指定 double 为基类型
- **测试用例**:
  ```typescript
  enum DoubleEnum: double { A = 0.0, B = 1.5, C = 3.14159 }

  let de: DoubleEnum = DoubleEnum.B
  console.log(de * 2)  // 输出 3.0
  ```
- **预期结果**: 正确使用显式 double 基类型

### 3.4 显式基类型不匹配（应该编译错误）
- **测试场景**: 显式基类型与初始化器类型不匹配
- **测试用例**:
  ```typescript
  // enum Wrong1: double { A, B, C }        // compile-time error，无显式初始化
  // enum Wrong2: long { A = 1, B = "abc" } // compile-time error，类型不匹配
  ```
- **预期结果**: 编译错误，类型不匹配或无显式初始化

### 3.5 无效的显式基类型（应该编译错误）
- **测试场景**: 使用无效类型作为基类型
- **测试用例**:
  ```typescript
  // enum WrongType: SomeCustomType { A, B } // compile-time error
  ```
- **预期结果**: 编译错误，基类型必须是数值或 string 类型

## 4. 初始化规则测试

### 4.1 所有成员无初始化器（整数基类型）
- **测试场景**: 所有成员都没有显式初始化器
- **测试用例**:
  ```typescript
  enum NoInit { A, B, C }

  let ni1: NoInit = NoInit.A  // 0
  let ni2: NoInit = NoInit.B  // 1
  let ni3: NoInit = NoInit.C  // 2
  ```
- **预期结果**: 从 0 开始自动递增

### 4.2 部分成员有初始化器
- **测试场景**: 只有部分成员有显式初始化器
- **测试用例**:
  ```typescript
  enum PartialInit { A, B = 5, C }

  let pi1: PartialInit = PartialInit.A  // 0
  let pi2: PartialInit = PartialInit.B  // 5
  let pi3: PartialInit = PartialInit.C  // 6
  ```
- **预期结果**: 未初始化的成员在前一成员基础上 +1

### 4.3 首个成员无初始化器（应该编译错误）
- **测试场景**: 首个成员无初始化器且基类型不是整数
- **测试用例**:
  ```typescript
  // enum WrongInit: string { A, B = "hello" } // compile-time error
  ```
- **预期结果**: 编译错误，非整数基类型必须显式初始化

### 4.4 非常量表达式后必须显式初始化（应该编译错误）
- **测试场景**: 非常量表达式后缺少显式初始化器
- **测试用例**:
  ```typescript
  function getValue() { return 1 }

  enum Wrong {
      A,
      B = getValue(),
      C // compile-time error，必须显式初始化
  }
  ```
- **预期结果**: 编译错误，非常量表达式后必须显式初始化所有后续成员

## 5. 常量枚举测试

### 5.1 基本常量枚举
- **测试场景**: 声明常量枚举
- **测试用例**:
  ```typescript
  const enum ConstStatus { Pending = 0, Active = 1 }

  let cs: ConstStatus = ConstStatus.Active  // 编译时内联为 1
  ```
- **预期结果**: 常量枚举编译时内联为值

### 5.2 常量枚举算术运算
- **测试场景**: 常量枚举成员的算术运算
- **测试用例**:
  ```typescript
  const enum Flags {
      None = 0,
      Read = 1 << 0,
      Write = 1 << 1,
      ReadWrite = Read | Write
  }

  let f: Flags = Flags.ReadWrite  // 编译时内联为 3
  ```
- **预期结果**: 运算在编译时求值

### 5.3 常量枚举字符串基类型
- **测试场景**: 基于字符串的常量枚举
- **测试用例**:
  ```typescript
  const enum ConstString { Open = "open", Close = "close" }

  let cs: ConstString = ConstString.Open  // 编译时内联为 "open"
  ```
- **预期结果**: 字符串常量枚举正确内联

### 5.4 常量枚举混合类型错误（应该编译错误）
- **测试场景**: 常量枚举混合 int 和 string 值
- **测试用例**:
  ```typescript
  // const enum MixedConst { A = 1, B = "hello" } // compile-time error
  ```
- **预期结果**: 编译错误，不能混合类型

### 5.5 常量枚举非常量表达式（应该编译错误）
- **测试场景**: 使用非常量表达式初始化常量枚举
- **测试用例**:
  ```typescript
  // const enum Invalid {
  //     A = Math.sqrt(4),  // compile-time error
  //     B = someVariable   // compile-time error
  // }
  ```
- **预期结果**: 编译错误，必须是常量表达式

## 6. 常量枚举操作测试

### 6.1 常量枚举内联
- **测试场景**: 访问常量枚举成员时内联
- **测试用例**:
  ```typescript
  const enum Priority { Low = 1, Medium = 2, High = 3 }
  let p: Priority = Priority.Medium

  // 编译后内联为: let p: number = 2
  ```
- **预期结果**: 成员访问编译时替换为实际值

### 6.2 常量枚举比较操作
- **测试场景**: 常量枚举成员的比较操作
- **测试用例**:
  ```typescript
  const enum Priority { Low = 1, Medium = 2, High = 3 }
  let p: Priority = Priority.Medium

  if (p === Priority.High) { }  // 编译为: if (2 === 3)
  if (p < Priority.High) { }    // 编译为: if (2 < 3)
  ```
- **预期结果**: 比较操作在编译时求值

### 6.3 常量枚举超出范围的值
- **测试场景**: 常量枚举变量可以有超出范围的值
- **测试用例**:
  ```typescript
  const enum Status { Pending = 0, Active = 1, Completed = 2 }
  let s: Status = 99 as Status  // OK，编译时类型推断

  switch (s) {
      case Status.Pending:
          console.log("pending")
      case Status.Active:
          console.log("active")
      case Status.Completed:
          console.log("completed")
      default:
          console.log("unknown ", s)  // "unknown 99"
  }
  ```
- **预期结果**: 允许超出范围的值，无运行时检查

## 7. 常规枚举方法测试

### 7.1 静态方法 values()
- **测试场景**: 使用 values() 获取所有枚举成员
- **测试用例**:
  ```typescript
  enum Color { Red, Green, Blue }
  let colors = Color.values()
  // colors[0] 是 Color.Red
  // colors[1] 是 Color.Green
  // colors[2] 是 Color.Blue
  ```
- **预期结果**: 返回按声明顺序的数组

### 7.2 静态方法 getValueOf()
- **测试场景**: 使用 getValueOf() 通过名称获取成员
- **测试用例**:
  ```typescript
  enum Color { Red, Green, Blue }
  let red = Color.getValueOf("Red")
  // red 是 Color.Red
  ```
- **预期结果**: 返回对应的枚举成员

### 7.3 getValueOf() 不存在的名称（应该运行时错误）
- **测试场景**: 获取不存在的枚举成员名称
- **测试用例**:
  ```typescript
  enum Color { Red, Green, Blue }
  // let invalid = Color.getValueOf("Yellow") // throws runtime error
  ```
- **预期结果**: 运行时抛出错误

### 7.4 静态方法 fromValue()
- **测试场景**: 使用 fromValue() 通过值获取成员
- **测试用例**:
  ```typescript
  enum Color { Red = 5, Green = 10, Blue = 15 }
  let green = Color.fromValue(10)  // 返回 Color.Green
  ```
- **预期结果**: 返回对应的枚举成员

### 7.5 fromValue() 不存在的值（应该运行时错误）
- **测试场景**: 获取不存在的枚举值
- **测试用例**:
  ```typescript
  enum Color { Red = 5, Green = 10, Blue = 15 }
  // let invalid = Color.fromValue(20) // throws runtime error
  ```
- **预期结果**: 运行时抛出错误

### 7.6 多个相同值的优先级
- **测试场景**: 多个成员有相同值时的返回优先级
- **测试用例**:
  ```typescript
  enum E { One = 1, one = 1, oNe = 1 }
  let member = E.fromValue(1)
  console.log(member.getName())  // 输出 "oNe"（文本上最后的）
  ```
- **预期结果**: 返回文本上最后的成员

### 7.7 实例方法 toString()
- **测试场景**: 枚举值的字符串表示
- **测试用例**:
  ```typescript
  enum Color { Red, Green = 10, Blue }
  let c: Color = Color.Green
  console.log(c.toString())  // 输出 "10"
  ```
- **预期结果**: 返回枚举成员的值

### 7.8 实例方法 valueOf()
- **测试场景**: 获取枚举成员的实际值
- **测试用例**:
  ```typescript
  enum Color { Red, Green = 10, Blue }
  let c: Color = Color.Green
  console.log(c.valueOf())  // 输出 10
  ```
- **预期结果**: 返回枚举成员的值

### 7.9 实例方法 getName()
- **测试场景**: 获取枚举成员的名称
- **测试用例**:
  ```typescript
  enum Color { Red, Green = 10, Blue }
  let c: Color = Color.Green
  console.log(c.getName())  // 输出 "Green"
  ```
- **预期结果**: 返回枚举成员的名称

### 7.10 toString() 和 valueOf().toString() 的等价性
- **测试场景**: 验证两种方法返回相同值
- **测试用例**:
  ```typescript
  enum Color { Red, Green = 10, Blue }
  let c: Color = Color.Green
  console.log(c.toString() === c.valueOf().toString())  // 输出 true
  ```
- **预期结果**: 两种方法返回相同字符串

## 8. 枚举转换测试

### 8.1 隐式转换为数值类型
- **测试场景**: 枚举到数值类型的隐式转换
- **测试用例**:
  ```typescript
  enum Color { Red, Green, Blue }
  let x: number = Color.Red + 1  // 隐式转换为 int
  console.log(x)  // 输出 1
  ```
- **预期结果**: 可以进行数值运算

### 8.2 隐式转换为字符串类型
- **测试场景**: 字符串枚举到 string 的隐式转换
- **测试用例**:
  enum Command { Open = "open", Close = "close" }
  let s: string = Command.Open
  console.log(s.length)  // 输出 4
  ```
- **预期结果**: 可以作为字符串使用

### 8.3 枚举到字符串转换（数值枚举）
- **测试场景**: 数值枚举的字符串表示
- **测试用例**:
  ```typescript
  enum Status { Pending = 0, Active = 1 }
  let s: string = Status.Active.toString()  // 显式转换
  console.log(s)  // 输出 "1"
  ```
- **预期结果**: 返回值的字符串表示

## 9. 枚举导出测试

### 9.1 枚举导出
- **测试场景**: 导出枚举类型
- **测试用例**:
  ```typescript
  // module1.ets
  export enum Color { Red, Green, Blue }

  // module2.ets
  import { Color } from "./module1"
  let c: Color = Color.Red
  ```
- **预期结果**: 导出的枚举可以正常使用

### 9.2 枚举成员导出
- **测试场景**: 枚举导出时成员也被导出
- **测试用例**:
  ```typescript
  // 枚举 Color 导出时，Color.Red、Color.Green、Color.Blue 也被导出
  console.log(Color.Red)  // 需要通过限定名访问
  ```
- **预期结果**: 导出的枚举成员必须通过限定名访问

## 10. 限定名访问测试

### 10.1 枚举成员必须通过限定名访问
- **测试场景**: 枚举成员的访问方式
- **测试用例**:
  ```typescript
  enum Color { Red, Green, Blue }

  let c: Color = Color.Red  // 必须使用限定名
  // let r = Red  // compile-time error，不能直接访问
  ```
- **预期结果**: 枚举成员必须通过类型名访问

### 10.2 常量枚举初始化器中的例外
- **测试场景**: 常量枚举初始化器中可以省略限定名
- **测试用例**:
  ```typescript
  const enum Flags {
      Read,
      Write,
      ReadWrite = Read | Write  // 这里可以省略 Flags.
  }
  ```
- **预期结果**: 在初始化器中可以省略限定名

### 10.3 类实例成员访问
- **测试场景**: 通过类实例访问枚举成员
- **测试用例**:
  ```typescript
  class StatusDisplay {
      private status: Status

      constructor(s: Status) {
          this.status = s
      }

      show(): void {
          console.log(this.status)  // 通过实例访问
      }
  }
  ```
- **预期结果**: 通过实例正确访问枚举值

## 11. 枚举操作符测试

### 11.1 关系运算符
- **测试场景**: 枚举值的关系比较
- **测试用例**:
  ```typescript
  enum Priority { Low = 1, Medium = 2, High = 3 }
  let p: Priority = Priority.Medium

  console.log(p < Priority.High)   // 输出 true
  console.log(p > Priority.Low)    // 输出 true
  console.log(p >= Priority.Medium) // 输出 true
  console.log(p <= Priority.Medium) // 输出 true
  ```
- **预期结果**: 关系运算符正确比较枚举值

### 11.2 等性运算符
- **测试场景**: 枚举值的等性比较
- **测试用例**:
  ```typescript
  enum Status { Pending = 0, Active = 1 }
  let s1: Status = Status.Pending
  let s2: Status = Status.Active

  console.log(s1 === s2)  // 输出 false
  console.log(s1 !== s2)  // 输出 true
  ```
- **预期结果**: 等性运算符正确比较枚举值

### 11.3 常量枚举的关系运算符（编译时求值）
- **测试场景**: 常量枚举的关系运算在编译时求值
- **测试用例**:
  ```typescript
  const enum Priority { Low = 1, Medium = 2, High = 3 }
  let p: Priority = Priority.Medium

  if (p < Priority.High) { }  // 编译为: if (2 < 3)
  ```
- **预期结果**: 编译时求值，运行时直接使用结果

### 11.4 不同枚举类型的比较
- **测试场景**: 不同枚举类型的比较
- **测试用例**:
  ```typescript
  enum Status { Pending = 0, Active = 1 }
  enum Priority { Low = 1, High = 3 }

  let s: Status = Status.Active
  let p: Priority = Priority.Low

  console.log(s === p)  // 输出 false（类型不同）
  ```
- **预期结果**: 不同枚举类型比较返回 false

## 12. 边界情况测试

### 12.1 大数值枚举
- **测试场景**: 使用极大或极小值的枚举
- **测试用例**:
  ```typescript
  enum Large { Max = Number.MAX_SAFE_INTEGER, Min = Number.MIN_SAFE_INTEGER }
  let l: Large = Large.Max
  console.log(l + 1)  // 可能超出安全整数范围
  ```
- **预期结果**: 支持数值范围内的所有值

### 12.2 枚举作为对象键
- **测试场景**: 使用枚举作为对象属性
- **测试用例**:
  ```typescript
  enum Key { A, B }

  const obj = {
      [Key.A]: "valueA",
      [Key.B]: "valueB"
  }

  console.log(obj[Key.A])  // 输出 "valueA"
  ```
- **预期结果**: 枚举可以作为对象键使用

### 12.3 枚举作为数组索引
- **测试场景**: 使用枚举作为数组索引
- **测试用例**:
  ```typescript
  enum Index { Zero, One, Two }

  const arr = ["a", "b", "c"]
  console.log(arr[Index.One])  // 输出 "b"
  ```
- **预期结果**: 枚举可以作为数组索引使用

### 12.4 枚举的循环引用（类型层面）
- **测试场景**: 枚举类型在复杂类型中的使用
- **测试用例**:
  ```typescript
  enum Complex { Value1, Value2 }

  function process(c: Complex): Complex {
      return c === Complex.Value1 ? Complex.Value2 : Complex.Value1
  }
  ```
- **预期结果**: 枚举可以作为函数参数和返回类型

## 13. 错误场景测试

### 13.1 枚举重定义错误（应该编译错误）
- **测试场景**: 重复定义枚举
- **测试用例**:
  ```typescript
  // enum Color { Red, Green }
  // enum Color { Blue }  // compile-time error
  ```
- **预期结果**: 编译错误，不能重复定义同名枚举

### 13.2 非常量初始化错误（应该编译错误）
- **测试场景**: 使用运行时值初始化枚举
- **测试用例**:
  ```typescript
  let runtimeValue = 42

  // enum Dynamic { A = runtimeValue } // compile-time error
  ```
- **预期结果**: 编译错误，必须是编译时常量

### 13.3 类型不匹配错误（应该编译错误）
- **测试场景**: 枚举值与期望类型不匹配
- **测试用例**:
  ```typescript
  enum Numeric { A = 1 }
  let s: string = Numeric.A  // compile-time error
  ```
- **预期结果**: 编译错误，类型不匹配

### 13.4 未初始化的枚举成员错误（应该编译错误）
- **测试场景**: 非整数基类型下未初始化成员
- **测试用例**:
  ```typescript
  // enum StringEnum: string { A, B } // compile-time error
  ```
- **预期结果**: 编译错误，非整数基类型必须初始化

## 14. 性能和内存测试

### 14.1 常量枚举的内存占用
- **测试场景**: 常量枚举的内存使用
- **测试用例**:
  ```typescript
  const enum SmallConst { A, B, C }
  let v: SmallConst = SmallConst.A
  // 编译后 v 直接是数值 0，无额外内存开销
  ```
- **预期结果**: 常量枚举编译时内联，无运行时内存占用

### 14.2 常规枚举的内存占用
- **测试场景**: 常规枚举的内存使用
- **测试用例**:
  ```typescript
  enum Regular { A, B, C }
  let r: Regular = Regular.A
  // 需要维护枚举类和方法的运行时结构
  ```
- **预期结果**: 常规枚举有运行时结构，占用内存

## 测试优先级

### P0 - 核心功能（必须测试）
- 基本枚举声明和初始化
- 枚举基类型推断（int、string）
- 显式基类型声明
- 常量枚举 vs 常规枚举的区别
- 枚举成员的限定名访问

### P1 - 重要功能（应该测试）
- 枚举初始化规则（部分初始化、自动递增）
- 常量枚举的编译时内lining
- 常规枚举的静态方法（values、getValueOf、fromValue）
- 实例方法（toString、valueOf、getName）
- 隐式类型转换

### P2 - 边界情况（可以测试）
- 空枚举的兼容性
- 大数值和边界情况
- 枚举作为对象键和数组索引
- 性能和内存使用对比

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| 基本声明 | 100% |
| 基类型推断 | 100% |
| 显式基类型 | 100% |
| 初始化规则 | 100% |
| 常量枚举 | 100% |
| 常规枚举方法 | 100% |
| 类型转换 | 100% |
| 导出和访问 | 100% |
| 操作符支持 | 100% |
| 错误场景 | 100% |

## 关键规则验证

### 规则 1: 成员名称唯一性
- **规则**: 同一枚举中成员名称必须唯一
- **测试**: 见 1.5

### 规则 2: 基类型推断
- **规则**: 基类型根据初始化器自动推断为 int 或 string
- **测试**: 见 2.1, 2.2, 2.3, 2.4

### 规则 3: 初始化顺序
- **规则**: 未初始化成员在前一成员基础上 +1
- **测试**: 见 4.1, 4.2

### 规则 4: 常量枚举限制
- **规则**: 常量枚举只能使用常量表达式，编译时内联
- **测试**: 见 5.1, 5.5, 6.1

### 规则 5: 限定名访问
- **规则**: 枚举成员必须通过限定名访问（初始化器除外）
- **测试**: 见 10.1, 10.2

### 规则 6: 类型安全
- **规则**: 枚举不能转换为不兼容的类型
- **测试**: 见 8.1, 8.2, 11.4

## 注意事项

1. **⚠️ 常量枚举 vs 常规枚举**:
   - 常量枚举：编译时内联，无运行时开销
   - 常规枚举：有运行时结构，支持动态方法调用

2. **⚠️ 类型转换**:
   - 数值枚举可以隐式转换为数值类型
   - 字符串枚举可以隐式转换为字符串类型
   - 但不能随意转换到其他不兼容类型

3. **⚠️ 初始化规则**:
   - 无初始化器时必须为整数基类型
   - 混合初始化器会导致类型推断失败
   - 非常量表达式后必须显式初始化所有后续成员

4. **⚠️ 导出规则**:
   - 枚举导出时所有成员都被导出
   - 导出的成员必须通过限定名访问

5. **⚠️ 性能考虑**:
   - 常量枚举性能更优（编译时内联）
   - 常规枚举提供更多运行时功能
   - 根据需求选择合适的枚举类型