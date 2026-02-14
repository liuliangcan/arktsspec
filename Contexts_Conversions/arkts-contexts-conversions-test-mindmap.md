# ArkTS Contexts and Conversions 测试设计脑图

## 1. Contexts 概述测试

### 1.1 上下文类型
- **测试场景**: 验证三种上下文类型
- **测试用例**:
  ```typescript
  // Assignment-like contexts
  let x: number = 1

  // String operator contexts
  let str: string = "value: " + 10

  // Numeric operator contexts
  let sum: number = 1 + 2
  ```
- **预期结果**: 三种上下文类型都能正确识别和处理

---

## 2. Assignment-like Contexts 测试

### 2.1 Declaration Contexts - 变量声明
- **测试场景**: 变量声明上下文
- **测试用例**:
  ```typescript
  let x: number = 1
  let str: string = "hello"
  let bool: boolean = true
  ```
- **预期结果**: 变量声明时初始化器类型必须可赋值给变量类型

### 2.2 Declaration Contexts - 常量声明
- **测试场景**: 常量声明上下文
- **测试用例**:
  ```typescript
  const PI: number = 3.14
  const str: string = "done"
  const flag: boolean = true
  ```
- **预期结果**: 常量声明时初始化器类型必须可赋值给常量类型

### 2.3 Declaration Contexts - 字段声明
- **测试场景**: 类字段声明上下文
- **测试用例**:
  ```typescript
  class C {
    f: string = "aa"
    num: number = 10
    flag: boolean = true
  }
  ```
- **预期结果**: 字段初始化器类型必须可赋值给字段类型

### 2.4 Assignment Contexts - 变量赋值
- **测试场景**: 变量赋值上下文
- **测试用例**:
  ```typescript
  let x: number = 0
  x = 10  // assignment context

  let str: string = ""
  str = "hello"  // assignment context
  ```
- **预期结果**: 赋值表达式类型必须可赋值给变量类型

### 2.5 Assignment Contexts - 字段赋值
- **测试场景**: 对象字段赋值上下文
- **测试用例**:
  ```typescript
  class C {
    f: string = ""
  }

  let obj: C = new C()
  obj.f = "bb"  // assignment context

  new C().f = "cc"  // assignment context
  ```
- **预期结果**: 字段赋值类型必须可赋值给字段类型

### 2.6 Assignment Contexts - 泛型参数赋值
- **测试场景**: 泛型函数参数赋值上下文
- **测试用例**:
  ```typescript
  function foo<T1, T2>(p1: T1, p2: T2): void {
    let t1: T1 = p1  // assignment context
    let t2: T2 = p2  // assignment context
  }

  foo<number, string>(10, "hello")
  ```
- **预期结果**: 泛型类型参数赋值正确

### 2.7 Call Contexts - 函数调用
- **测试场景**: 函数调用参数赋值上下文
- **测试用例**:
  ```typescript
  function foo(s: string): void {}

  foo("hello")  // call context
  ```
- **预期结果**: 参数类型必须可赋值给形参类型

### 2.8 Call Contexts - 方法调用
- **测试场景**: 方法调用参数赋值上下文
- **测试用例**:
  ```typescript
  class Calculator {
    add(a: number, b: number): number {
      return a + b
    }
  }

  let calc: Calculator = new Calculator()
  calc.add(10, 20)  // call context
  ```
- **预期结果**: 方法参数类型必须可赋值给形参类型

### 2.9 Call Contexts - 构造函数调用
- **测试场景**: 构造函数参数赋值上下文
- **测试用例**:
  ```typescript
  class Person {
    constructor(public name: string, public age: number) {}
  }

  let person: Person = new Person("Alice", 30)  // call context
  ```
- **预期结果**: 构造函数参数类型必须可赋值给形参类型

### 2.10 Call Contexts - Lambda 调用
- **测试场景**: Lambda 表达式调用上下文
- **测试用例**:
  ```typescript
  let add: (a: number, b: number) => number = (a, b) => a + b

  add(10, 20)  // call context
  ```
- **预期结果**: Lambda 参数类型必须可赋值给形参类型

### 2.11 Return Contexts - 函数返回值
- **测试场景**: 函数返回值上下文
- **测试用例**:
  ```typescript
  function add(a: number, b: number): number {
    return a + b  // return context
  }

  function greet(name: string): string {
    return "Hello, " + name  // return context
  }
  ```
- **预期结果**: 返回表达式类型必须可赋值给返回类型

### 2.12 Return Contexts - 方法返回值
- **测试场景**: 方法返回值上下文
- **测试用例**:
  ```typescript
  class Calculator {
    add(a: number, b: number): number {
      return a + b  // return context
    }
  }
  ```
- **预期结果**: 方法返回表达式类型必须可赋值给返回类型

### 2.13 Return Contexts - Lambda 返回值
- **测试场景**: Lambda 返回值上下文
- **测试用例**:
  ```typescript
  let add: (a: number, b: number) => number = (a, b) => {
    return a + b  // return context
  }
  ```
- **预期结果**: Lambda 返回表达式类型必须可赋值给返回类型

### 2.14 Composite Literal Contexts - 数组字面量
- **测试场景**: 数组元素赋值上下文
- **测试用例**:
  ```typescript
  let a: number[] = [1, 2, 3]  // composite literal context
  let b: string[] = ["a", "b", "c"]  // composite literal context
  ```
- **预期结果**: 数组元素类型必须可赋值给数组元素类型

### 2.15 Composite Literal Contexts - 复杂场景
- **测试场景**: 数组元素从表达式推断
- **测试用例**:
  ```typescript
  let str: string = "hello"
  let a: number[] = [str.length, 11]  // composite literal context
  ```
- **预期结果**: 数组元素从表达式中正确推断

### 2.16 Assignability 错误（应该编译错误）
- **测试场景**: 类型不可赋值
- **测试用例**:
  ```typescript
  let x: number = "string"  // compile-time error

  function foo(s: string): void {}
  foo(123)  // compile-time error
  ```
- **预期结果**: 编译错误，类型不可赋值

---

## 3. String Operator Contexts 测试

### 3.1 整数类型转字符串
- **测试场景**: 整数类型与字符串连接
- **测试用例**:
  ```typescript
  console.log("value is " + 123)  // prints "value is 123"
  console.log("int: " + 42)  // prints "int: 42"
  console.log("byte: " + 10)  // prints "byte: 10"
  ```
- **预期结果**: 整数转换为十进制字符串

### 3.2 BigInt 转字符串
- **测试场景**: BigInt 与字符串连接
- **测试用例**:
  ```typescript
  console.log("BigInt is " + 123n)  // prints "BigInt is 123"
  console.log("" + 999999999999999999n)  // prints "999999999999999999"
  ```
- **预期结果**: BigInt 转换为十进制字符串

### 3.3 浮点类型转字符串
- **测试场景**: 浮点类型与字符串连接
- **测试用例**:
  ```typescript
  console.log("float: " + 3.14)  // prints "float: 3.14"
  console.log("double: " + 2.718281828)  // prints "double: 2.718281828"
  ```
- **预期结果**: 浮点数转换为十进制字符串，不丢失信息

### 3.4 Boolean 转字符串
- **测试场景**: Boolean 与字符串连接
- **测试用例**:
  ```typescript
  console.log("flag: " + true)  // prints "flag: true"
  console.log("flag: " + false)  // prints "flag: false"
  ```
- **预期结果**: Boolean 转换为 "true" 或 "false"

### 3.5 枚举类型转字符串（字符串值）
- **测试场景**: 字符串枚举与字符串连接
- **测试用例**:
  ```typescript
  enum StringEnum { a = "a", b = "b", c = "c" }

  console.log("enum: " + StringEnum.a)  // prints "enum: a"
  console.log("enum: " + StringEnum.b)  // prints "enum: b"
  ```
- **预期结果**: 字符串枚举转换为枚举常量值

### 3.6 Null 转字符串
- **测试场景**: null 与字符串连接
- **测试用例**:
  ```typescript
  console.log("" + null)  // prints "null"
  console.log("value: " + null)  // prints "value: null"
  ```
- **预期结果**: null 转换为字符串 "null"

### 3.7 Undefined 转字符串
- **测试场景**: undefined 与字符串连接
- **测试用例**:
  ```typescript
  console.log("" + undefined)  // prints "undefined"
  console.log("value: " + undefined)  // prints "value: undefined"
  ```
- **预期结果**: undefined 转换为字符串 "undefined"

### 3.8 Nullish 类型转字符串
- **测试场景**: 联合类型中的 nullish 值
- **测试用例**:
  ```typescript
  let x: string | null = null
  console.log("string is " + x)  // prints "string is null"

  let y: string | undefined = undefined
  console.log("string is " + y)  // prints "string is undefined"
  ```
- **预期结果**: Nullish 值转换为 "null" 或 "undefined"

### 3.9 引用类型转字符串
- **测试场景**: 引用类型与字符串连接
- **测试用例**:
  ```typescript
  class Person {
    name: string = "Alice"

    toString(): string {
      return this.name
    }
  }

  let person: Person = new Person()
  console.log("person: " + person)  // prints "person: Alice"
  ```
- **预期结果**: 引用类型调用 toString() 方法

### 3.10 枚举类型转字符串（非字符串值）
- **测试场景**: 非字符串枚举与字符串连接
- **测试用例**:
  ```typescript
  enum NumberEnum { a = 1, b = 2, c = 3 }

  console.log("enum: " + NumberEnum.a)  // prints "enum: 1"
  console.log("enum: " + NumberEnum.b)  // prints "enum: 2"
  ```
- **预期结果**: 非字符串枚举调用 toString() 方法

### 3.11 字符串连接的反向操作
- **测试场景**: 字符串在右侧
- **测试用例**:
  ```typescript
  console.log(15 + " steps")  // prints "15 steps"
  console.log(3.14 + " is pi")  // prints "3.14 is pi"
  ```
- **预期结果**: 无论字符串在哪一侧，都正确转换

### 3.12 多个字符串连接
- **测试场景**: 多个值的字符串连接
- **测试用例**:
  ```typescript
  let result: string = 1 + " + " + 2 + " = " + 3
  console.log(result)  // prints "1 + 2 = 3"
  ```
- **预期结果**: 多个值正确转换为字符串并连接

---

## 4. Numeric Operator Contexts 测试

### 4.1 一元表达式
- **测试场景**: 一元算术运算符
- **测试用例**:
  ```typescript
  let x: number = 10
  let neg: number = -x  // unary expression
  let pos: number = +x  // unary expression
  ```
- **预期结果**: 一元运算符正确应用数值上下文

### 4.2 幂运算表达式
- **测试场景**: 幂运算符
- **测试用例**:
  ```typescript
  let power: number = 2 ** 3  // 8
  let square: number = 5 ** 2  // 25
  ```
- **预期结果**: 幂运算符正确应用数值上下文

### 4.3 乘法表达式
- **测试场景**: 乘法运算符
- **测试用例**:
  ```typescript
  let product: number = 3 * 4  // 12
  let division: number = 10 / 2  // 5
  let remainder: number = 10 % 3  // 1
  ```
- **预期结果**: 乘法运算符正确应用数值上下文

### 4.4 加法表达式
- **测试场景**: 加法运算符
- **测试用例**:
  ```typescript
  let sum: number = 5 + 3  // 8
  let diff: number = 10 - 4  // 6
  ```
- **预期结果**: 加法运算符正确应用数值上下文

### 4.5 移位表达式
- **测试场景**: 移位运算符
- **测试用例**:
  ```typescript
  let left: number = 1 << 3  // 8
  let right: number = 8 >> 2  // 2
  let unsigned: number = -8 >>> 2
  ```
- **预期结果**: 移位运算符正确应用数值上下文

### 4.6 关系表达式
- **测试场景**: 关系运算符
- **测试用例**:
  ```typescript
  let lt: boolean = 3 < 5  // true
  let gt: boolean = 5 > 3  // true
  let le: boolean = 3 <= 3  // true
  let ge: boolean = 5 >= 3  // true
  ```
- **预期结果**: 关系运算符正确应用数值上下文

### 4.7 相等表达式
- **测试场景**: 相等运算符
- **测试用例**:
  ```typescript
  let eq: boolean = 5 == 5  // true
  let ne: boolean = 5 != 3  // true
  let seq: boolean = 5 === 5  // true
  let sne: boolean = 5 !== 3  // true
  ```
- **预期结果**: 相等运算符正确应用数值上下文

### 4.8 位运算表达式
- **测试场景**: 位运算符
- **测试用例**:
  ```typescript
  let and: number = 5 & 3  // 1
  let or: number = 5 | 3  // 7
  let xor: number = 5 ^ 3  // 6
  let not: number = ~5  // -6
  ```
- **预期结果**: 位运算符正确应用数值上下文

### 4.9 逻辑与表达式
- **测试场景**: 条件与运算符
- **测试用例**:
  ```typescript
  let result: boolean = true && false  // false
  let result2: boolean = true && true  // true
  ```
- **预期结果**: 逻辑与运算符正确应用

### 4.10 逻辑或表达式
- **测试场景**: 条件或运算符
- **测试用例**:
  ```typescript
  let result: boolean = true || false  // true
  let result2: boolean = false || false  // false
  ```
- **预期结果**: 逻辑或运算符正确应用

### 4.11 枚举类型的数值上下文
- **测试场景**: 枚举值在数值运算中
- **测试用例**:
  ```typescript
  enum NumberEnum { a = 1, b = 2, c = 3 }

  let sum: number = NumberEnum.a + NumberEnum.b  // 3
  let product: number = NumberEnum.a * 2  // 2
  ```
- **预期结果**: 枚举值按其基类型进行数值运算

---

## 5. Numeric Conversions for Relational and Equality Operands 测试

### 5.1 隐式 widening 转换 - 关系运算符
- **测试场景**: 不同大小的数值类型比较
- **测试用例**:
  ```typescript
  let a: int = 1
  let b: long = 0

  if (b < a) {  // 'a' converted to 'long' prior to comparison
    console.log("b < a")
  }
  ```
- **预期结果**: 较小类型转换为较大类型后比较

### 5.2 BigInt 与整数比较
- **测试场景**: BigInt 与整数类型比较
- **测试用例**:
  ```typescript
  let a: int = 10
  let b: bigint = 5n

  if (b < a) {  // 'a' converted to 'bigint' prior to comparison
    console.log("b < a")
  }
  ```
- **预期结果**: 整数转换为 BigInt 后比较

### 5.3 BigInt 与浮点数比较
- **测试场景**: BigInt 与浮点类型比较
- **测试用例**:
  ```typescript
  let a: bigint = 10n
  let b: double = 5.5

  if (b < a) {  // 'a' converted to double (integer part)
    console.log("b < a")
  }
  ```
- **预期结果**: BigInt 转换为浮点数（整数部分）后比较

### 5.4 隐式 widening 转换 - 相等运算符
- **测试场景**: 不同大小的数值类型相等比较
- **测试用例**:
  ```typescript
  let a: int = 10
  let b: long = 10

  let equal: boolean = a == b  // 'a' converted to 'long'
  console.log(equal)  // true
  ```
- **预期结果**: 较小类型转换为较大类型后比较

### 5.5 BigInt 与整数相等比较
- **测试场景**: BigInt 与整数类型相等比较
- **测试用例**:
  ```typescript
  let a: int = 10
  let b: bigint = 10n

  let equal: boolean = a == b  // 'a' converted to 'bigint'
  console.log(equal)  // true
  ```
- **预期结果**: 整数转换为 BigInt 后比较

---

## 6. Widening Numeric Conversions 测试

### 6.1 byte 转换
- **测试场景**: byte 转换到更大类型
- **测试用例**:
  ```typescript
  function foo(l: long): void {}

  let b: byte = 1
  let s: short = b  // byte to short
  let i: int = b    // byte to int
  let l: long = b   // byte to long
  let f: float = b  // byte to float
  let d: double = b // byte to double

  foo(b)  // byte to long conversion
  ```
- **预期结果**: byte 可以转换到 short, int, long, float, double

### 6.2 short 转换
- **测试场景**: short 转换到更大类型
- **测试用例**:
  ```typescript
  function foo(l: long): void {}

  let s: short = 2
  let i: int = s    // short to int
  let l: long = s   // short to long
  let f: float = s  // short to float
  let d: double = s // short to double

  foo(s)  // short to long conversion
  ```
- **预期结果**: short 可以转换到 int, long, float, double

### 6.3 int 转换
- **测试场景**: int 转换到更大类型
- **测试用例**:
  ```typescript
  function foo(l: long): void {}
  function bar(d: double): void {}

  let i: int = 3
  let l: long = i   // int to long
  let f: float = i  // int to float
  let d: double = i // int to double

  foo(i)  // int to long conversion
  bar(i)  // int to double conversion
  ```
- **预期结果**: int 可以转换到 long, float, double

### 6.4 long 转换
- **测试场景**: long 转换到更大类型
- **测试用例**:
  ```typescript
  let l: long = 4
  let f: float = l  // long to float
  let d: double = l // long to double
  ```
- **预期结果**: long 可以转换到 float, double

### 6.5 float 转换
- **测试场景**: float 转换到更大类型
- **测试用例**:
  ```typescript
  function bar(d: double): void {}

  let f: float = 3.14
  let d: double = f  // float to double

  bar(f)  // float to double conversion
  ```
- **预期结果**: float 可以转换到 double

### 6.6 整数到浮点的精度损失
- **测试场景**: 整数转换到浮点可能丢失精度
- **测试用例**:
  ```typescript
  let large: long = 9007199254740993  // 2^53 + 1
  let d: double = large

  console.log(d)  // 可能因 IEEE 754 round-to-nearest 而丢失精度
  ```
- **预期结果**: 按 IEEE 754 round-to-nearest 模式正确舍入

### 6.7 Widening 转换无运行时错误
- **测试场景**: Widening 转换不会导致运行时错误
- **测试用例**:
  ```typescript
  let b: byte = 127
  let i: int = b  // widening conversion, no runtime error

  let s: short = 32767
  let l: long = s  // widening conversion, no runtime error
  ```
- **预期结果**: Widening 转换从不导致运行时错误

---

## 7. Widening Numeric to a Union Type 测试

### 7.1 数值字面量类型推断到联合类型
- **测试场景**: 数值字面量赋值给联合类型
- **测试用例**:
  ```typescript
  let u: byte | int = 256  // ok, type inference for numeric literal
  console.log(u instanceof int)  // output: true
  ```
- **预期结果**: 字面量 256 推断为 int 类型

### 7.2 子类型关系（无 widening）
- **测试场景**: 相同类型赋值给联合类型
- **测试用例**:
  ```typescript
  let s: short = 1
  let i: int = 2

  let u: byte | int = i  // ok, subtyping
  console.log(u instanceof int)  // output: true
  ```
- **预期结果**: int 是 byte | int 的子类型，无需转换

### 7.3 Widening 到联合类型
- **测试场景**: 较小类型 widening 到联合类型中的较大类型
- **测试用例**:
  ```typescript
  let s: short = 1
  let u: byte | int = s  // ok, widening to union type, short => int conversion
  console.log(u instanceof int)  // output: true
  ```
- **预期结果**: short widening 为 int（联合类型中的较大类型）

### 7.4 无合适的联合类型成员（应该编译错误）
- **测试场景**: 联合类型中没有合适的类型
- **测试用例**:
  ```typescript
  let l: long = 100
  // let u: byte | short = l  // compile-time error: no suitable type in union
  ```
- **预期结果**: 编译错误，联合类型中没有足够大的类型

### 7.5 多个数值类型的联合类型
- **测试场景**: 联合类型中有多个数值类型
- **测试用例**:
  ```typescript
  let s: short = 10
  let u: int | long = s  // ok, widening to int (smallest suitable type)
  console.log(u instanceof int)  // output: true
  ```
- **预期结果**: Widening 到联合类型中最小的合适类型

### 7.6 联合类型中有多个相同大小的类型（应该编译错误）
- **测试场景**: 联合类型中有多个相同大小的类型
- **测试用例**:
  ```typescript
  let b: byte = 10
  // let u: short | int = b  // 可能编译错误：歧义（取决于实现）
  ```
- **预期结果**: 取决于具体实现

---

## 8. Enumeration to Numeric Type Conversion 测试

### 8.1 整数枚举到数值类型
- **测试场景**: 整数枚举转换为数值类型
- **测试用例**:
  ```typescript
  enum IntegerEnum { a, b, c }
  let int_enum: IntegerEnum = IntegerEnum.b
  let int_value: int = int_enum  // int_value will get the value 1
  let number_value: number = int_enum  // number_value will get the value 1
  ```
- **预期结果**: 枚举值转换为其数值基础类型的值

### 8.2 整数枚举到更大数值类型
- **测试场景**: 整数枚举 widening 到更大类型
- **测试用例**:
  ```typescript
  enum IntegerEnum { a, b, c }
  let int_enum: IntegerEnum = IntegerEnum.b

  let l: long = int_enum  // widening to long
  let d: double = int_enum  // widening to double
  ```
- **预期结果**: 枚举值 widening 到更大的数值类型

### 8.3 浮点数枚举到数值类型
- **测试场景**: 浮点数枚举转换为数值类型
- **测试用例**:
  ```typescript
  enum DoubleEnum: double { a = 1.0, b = 2.0, c = 3.141592653589 }
  let d_enum: DoubleEnum = DoubleEnum.a
  let d_value: double = d_enum  // d_value will get the value 1.0
  ```
- **预期结果**: 浮点数枚举转换为其浮点数值

### 8.4 枚举到联合类型
- **测试场景**: 枚举值赋值给联合类型
- **测试用例**:
  ```typescript
  enum IntegerEnum { a, b, c }
  let int_enum: IntegerEnum = IntegerEnum.b

  let u: int | string = int_enum  // ok, int is in union
  console.log(u instanceof int)  // output: true
  ```
- **预期结果**: 枚举值转换到联合类型中的合适类型

### 8.5 枚举转换无运行时错误
- **测试场景**: 枚举到数值类型的转换不导致运行时错误
- **测试用例**:
  ```typescript
  enum IntegerEnum { a, b, c }
  let int_enum: IntegerEnum = IntegerEnum.b

  let int_value: int = int_enum  // no runtime error
  let number_value: number = int_enum  // no runtime error
  ```
- **预期结果**: 枚举转换从不导致运行时错误

---

## 9. Enumeration to string Type Conversion 测试

### 9.1 字符串枚举到字符串
- **测试场景**: 字符串枚举转换为字符串
- **测试用例**:
  ```typescript
  enum StringEnum { a = "a", b = "b", c = "c" }
  let s_enum: StringEnum = StringEnum.a
  let s: string = s_enum  // 's' will get the value of "a"
  ```
- **预期结果**: 字符串枚举转换为其字符串值

### 9.2 字符串枚举到联合类型
- **测试场景**: 字符串枚举赋值给联合类型
- **测试用例**:
  ```typescript
  enum StringEnum { a = "a", b = "b", c = "c" }
  let s_enum: StringEnum = StringEnum.a

  let u: string | number = s_enum  // 'u' will get the value of "a"
  console.log(u instanceof string)  // output: true
  ```
- **预期结果**: 字符串枚举转换到联合类型中的 string 类型

### 9.3 字符串枚举转换无运行时错误
- **测试场景**: 字符串枚举转换不导致运行时错误
- **测试用例**:
  ```typescript
  enum StringEnum { a = "a", b = "b", c = "c" }
  let s_enum: StringEnum = StringEnum.a

  let s: string = s_enum  // no runtime error
  ```
- **预期结果**: 字符串枚举转换从不导致运行时错误

---

## 10. Numeric Casting Conversions 测试

### 10.1 浮点数到整数 - toInt()
- **测试场景**: 浮点数转换为整数
- **测试用例**:
  ```typescript
  function process_int(an_int: int): void {}

  let pi = 3.14
  process_int(pi.toInt())  // explicit casting

  let d: double = 9.99
  let i: int = d.toInt()  // 9 (truncated)
  ```
- **预期结果**: 浮点数截断为整数

### 10.2 Double 到 Float 转换
- **测试场景**: double 转换为 float
- **测试用例**:
  ```typescript
  let d: double = 3.141592653589793
  let f: float = d.toFloat()

  console.log(f)  // 可能损失精度
  ```
- **预期结果**: 按 IEEE 754 规则转换，可能损失精度

### 10.3 Double NaN 转 Float
- **测试场景**: double NaN 转换为 float
- **测试用例**:
  ```typescript
  let d_nan: double = NaN
  let f_nan: float = d_nan.toFloat()

  console.log(Number.isNaN(f_nan))  // true
  ```
- **预期结果**: double NaN 转换为 float NaN

### 10.4 Double Infinity 转 Float
- **测试场景**: double 无穷大转换为 float
- **测试用例**:
  ```typescript
  let d_inf: double = Infinity
  let f_inf: float = d_inf.toFloat()

  console.log(f_inf)  // Infinity

  let d_neg_inf: double = -Infinity
  let f_neg_inf: float = d_neg_inf.toFloat()

  console.log(f_neg_inf)  // -Infinity
  ```
- **预期结果**: double 无穷大转换为同符号的 float 无穷大

### 10.5 浮点数到 long/int - NaN
- **测试场景**: NaN 转换为整数
- **测试用例**:
  ```typescript
  let nan: double = NaN
  let i: int = nan.toInt()

  console.log(i)  // 0
  ```
- **预期结果**: NaN 转换为 0

### 10.6 浮点数到 long/int - 正无穷大
- **测试场景**: 正无穷大转换为整数
- **测试用例**:
  ```typescript
  let pos_inf: double = Infinity
  let i: int = pos_inf.toInt()

  console.log(i)  // 最大可表示的 int 值
  ```
- **预期结果**: 转换为目标类型的最大值

### 10.7 浮点数到 long/int - 负无穷大
- **测试场景**: 负无穷大转换为整数
- **测试用例**:
  ```typescript
  let neg_inf: double = -Infinity
  let i: int = neg_inf.toInt()

  console.log(i)  // 最小可表示的 int 值
  ```
- **预期结果**: 转换为目标类型的最小值

### 10.8 浮点数到 long/int - 超出范围
- **测试场景**: 浮点数超出目标类型范围
- **测试用例**:
  ```typescript
  let huge: double = 1e20
  let i: int = huge.toInt()

  console.log(i)  // 最大可表示的 int 值
  ```
- **预期结果**: 转换为目标类型的最大值

### 10.9 浮点数到 long/int - 正常值
- **测试场景**: 浮点数按 round-toward-zero 转换
- **测试用例**:
  ```typescript
  let d1: double = 3.7
  let i1: int = d1.toInt()
  console.log(i1)  // 3 (向零舍入)

  let d2: double = -3.7
  let i2: int = d2.toInt()
  console.log(i2)  // -3 (向零舍入)
  ```
- **预期结果**: 按 IEEE 754 round-toward-zero 模式转换

### 10.10 浮点数到 byte/short - 两步转换
- **测试场景**: 浮点数转换为 byte 或 short
- **测试用例**:
  ```typescript
  let d: double = 3.7
  let b: byte = d.toByte()  // 先转 int, 再转 byte

  console.log(b)  // 3
  ```
- **预期结果**: 先转换为 int，再转换为目标类型

### 10.11 整数到更小整数类型 - 丢弃高位
- **测试场景**: 整数转换为更小的整数类型
- **测试用例**:
  ```typescript
  let i: int = 300
  let b: byte = i.toByte()

  console.log(b)  // 44 (300 % 256 = 44)
  ```
- **预期结果**: 丢弃高位，只保留最低 N 位

### 10.12 整数到更小整数类型 - 符号变化
- **测试场景**: 整数转换可能导致符号变化
- **测试用例**:
  ```typescript
  let i: int = 128
  let b: byte = i.toByte()

  console.log(b)  // -128 (byte 范围: -128 到 127)
  ```
- **预期结果**: 转换后符号可能改变

### 10.13 数值强制转换无运行时错误
- **测试场景**: 数值强制转换不导致运行时错误
- **测试用例**:
  ```typescript
  let d: double = 1e20
  let i: int = d.toInt()  // no runtime error

  let large: long = 9007199254740993
  let f: float = large.toFloat()  // no runtime error
  ```
- **预期结果**: 数值强制转换从不导致运行时错误

---

## 11. 边界情况测试

### 11.1 最小值和最大值转换
- **测试场景**: 边界值转换
- **测试用例**:
  ```typescript
  let max_int: int = 2147483647
  let l: long = max_int  // widening

  let min_int: int = -2147483648
  let d: double = min_int  // widening
  ```
- **预期结果**: 边界值正确转换

### 11.2 负数的字符串转换
- **测试场景**: 负数转字符串
- **测试用例**:
  ```typescript
  console.log("" + (-123))  // "-123"
  console.log("" + (-3.14))  // "-3.14"
  ```
- **预期结果**: 负数正确转换为字符串

### 11.3 零的字符串转换
- **测试场景**: 零转字符串
- **测试用例**:
  ```typescript
  console.log("" + 0)  // "0"
  console.log("" + 0.0)  // "0"
  console.log("" + (-0))  // "0" 或 "-0"
  ```
- **预期结果**: 零正确转换为字符串

### 11.4 科学计数法的字符串转换
- **测试场景**: 科学计数法转字符串
- **测试用例**:
  ```typescript
  console.log("" + 1e10)  // "10000000000"
  console.log("" + 1e-10)  // "1e-10" 或 "0.0000000001"
  ```
- **预期结果**: 科学计数法正确转换

### 11.5 复杂联合类型的转换
- **测试场景**: 复杂联合类型
- **测试用例**:
  ```typescript
  let s: short = 10
  let u: byte | short | int | long = s  // ok

  console.log(u instanceof short)  // true (子类型，无需转换)
  ```
- **预期结果**: 正确处理复杂联合类型

---

## 测试优先级

### P0 - 核心功能（必须测试）
- Assignment-like Contexts（声明、赋值、调用、返回）
- String Operator Contexts（字符串连接转换）
- Widening Numeric Conversions（byte, short, int, long, float, double）
- Numeric Casting Conversions（toInt, toFloat, toDouble 等）

### P1 - 重要功能（应该测试）
- Numeric Operator Contexts（各种算术运算符）
- Widening Numeric to a Union Type
- Enumeration to Numeric Type Conversion
- Enumeration to string Type Conversion
- Numeric Conversions for Relational and Equality Operands

### P2 - 边界情况（可以测试）
- BigInt 转换
- 边界值转换
- 复杂联合类型
- NaN、Infinity 转换
- 精度损失场景

---

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| Assignment-like Contexts | 100% |
| String Operator Contexts | 100% |
| Numeric Operator Contexts | 100% |
| Widening Numeric Conversions | 100% |
| Widening Numeric to Union Type | 100% |
| Enumeration to Numeric | 100% |
| Enumeration to string | 100% |
| Numeric Casting Conversions | 100% |
| Relational/Equality Conversions | 100% |

---

## 关键规则验证

### 规则 1: Assignment-like Contexts 可赋值性
- **规则**: 所有赋值类上下文要求表达式类型可赋值给目标类型
- **测试**: 见 2.1-2.16

### 规则 2: String Operator Contexts 自动转换
- **规则**: 字符串连接操作符自动将非字符串操作数转换为字符串
- **测试**: 见 3.1-3.12

### 规则 3: Widening Numeric Conversions 无损失
- **规则**: Widening 转换不会丢失数值的总体大小信息（整数到浮点可能丢失最低位）
- **测试**: 见 6.1-6.7

### 规则 4: Numeric Casting Conversions 可能有损
- **规则**: 强制类型转换可能丢失精度或范围
- **测试**: 见 10.1-10.13

### 规则 5: 枚举转换基于基类型
- **规则**: 枚举值转换基于其基类型（数值或字符串）
- **测试**: 见 8.1-8.5, 9.1-9.3

### 规则 6: Union Type Widening 选择
- **规则**: Widening 到联合类型时，选择联合类型中唯一的较大数值类型
- **测试**: 见 7.1-7.6

### 规则 7: BigInt 转换规则
- **规则**: BigInt 可以与整数和浮点数进行比较，遵循特定转换规则
- **测试**: 见 5.2, 5.3, 5.5

### 规则 8: 转换无运行时错误
- **规则**: 所有隐式转换和数值强制转换都不会导致运行时错误
- **测试**: 见 6.7, 8.5, 9.3, 10.13

---

## 注意事项

1. **⚠️ 文档未明确说明的内容**：
   - 科学计数法浮点数的字符串转换格式
   - 复杂联合类型的歧义处理
   - BigInt 到浮点数转换的精度损失
   - 负零的字符串转换

2. **测试原则**：
   - 严格遵循 ArkTS 静态类型规范
   - 不假设 TypeScript 特性
   - 所有测试用例必须可编译（除非测试错误场景）
   - 验证所有关键规则

3. **测试工具**：
   - 使用 ArkTS 编译器进行编译测试
   - 使用运行时测试验证转换行为
   - 使用类型检查工具验证类型推断
   - 使用数值分析工具验证转换精度

4. **与 TypeScript 的差异**：
   - ArkTS 有更严格的数值类型系统（byte, short, int, long, float, double）
   - ArkTS 需要显式的强制转换方法（toInt, toFloat 等）
   - ArkTS 不支持 TypeScript 的某些隐式类型转换
   - ArkTS 对枚举类型有更明确的转换规则

5. **IEEE 754 相关**：
   - 浮点数转换遵循 IEEE 754 标准
   - Round-to-nearest 和 round-toward-zero 模式
   - NaN 和 Infinity 的特殊处理
