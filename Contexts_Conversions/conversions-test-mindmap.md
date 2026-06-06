# ArkTS Contexts and Conversions 测试设计脑图

## 1. 赋值类上下�?�?声明上下文（6.1�?
### 1.1 变量声明带显式类型注�?number
- **测试场景**: 基本类型变量声明
- **测试用例**:
  ```typescript
  let x: number = 1
  const str: string = "done"
  console.log(x)   // 1
  console.log(str)  // done
  ```
- **预期结果**: 编译通过，变量类型和值正�?
### 1.2 类字段声明初始化
- **测试场景**: 类中字段带显式类型和初始�?- **测试用例**:
  ```typescript
  class C {
      f: string = "aa"
      n: int = 10
  }
  let obj = new C()
  console.log(obj.f)  // "aa"
  console.log(obj.n)  // 10
  ```
- **预期结果**: 编译通过，字段类型和初始值正�?
### 1.3 变量声明char类型
- **测试场景**: char类型变量声明
- **测试用例**:
  ```typescript
  let ch: char = c'a'
  console.log(ch)  // 'a'
  ```
- **预期结果**: 编译通过，char类型正确

---

## 2. 赋值类上下�?�?赋值上下文�?.1�?
### 2.1 同类型赋�?- **测试场景**: 变量赋值类型一�?- **测试用例**:
  ```typescript
  let x: number = 0
  let str: string = "hello"
  x = str.length
  console.log(x)  // 5
  ```
- **预期结果**: 编译通过

### 2.2 对象字段赋�?- **测试场景**: 对象字段赋�?- **测试用例**:
  ```typescript
  class C { f: string = "aa" }
  new C().f = "bb"
  ```
- **预期结果**: 编译通过

### 2.3 数组元素赋�?- **测试场景**: 数组下标赋�?- **测试用例**:
  ```typescript
  let arr: number[] = [1, 2, 3]
  arr[0] = 10
  console.log(arr[0])  // 10
  ```
- **预期结果**: 编译通过

---

## 3. 赋值类上下�?�?调用上下文（6.1�?
### 3.1 函数调用实参到形参同类型
- **测试场景**: 函数调用参数类型匹配
- **测试用例**:
  ```typescript
  function foo(s: string): void {
      console.log(s)
  }
  foo("hello")  // 输出 "hello"
  ```
- **预期结果**: 编译通过

### 3.2 泛型函数调用类型推断
- **测试场景**: 泛型函数调用时类型自动推�?- **测试用例**:
  ```typescript
  function foo<T1, T2>(p1: T1, p2: T2): void {
      let t1: T1 = p1
      let t2: T2 = p2
  }
  foo(1, "a")  // T1=number, T2=string
  ```
- **预期结果**: 编译通过

### 3.3 构造函数调用参数宽�?- **测试场景**: 构造函数参数隐式宽�?- **测试用例**:
  ```typescript
  class Box {
      constructor(public value: long) {}
  }
  let b: int = 42
  let box = new Box(b)  // int �?long 隐式宽化
  console.log(box.value)  // 42
  ```
- **预期结果**: 编译通过

---

## 4. 赋值类上下�?�?返回上下文（6.1�?
### 4.1 函数返回同类�?- **测试场景**: 函数返回值类型与声明一�?- **测试用例**:
  ```typescript
  function getNumber(): int {
      return 1
  }
  console.log(getNumber())  // 1
  ```
- **预期结果**: 编译通过

### 4.2 方法返回枚举到数�?- **测试场景**: 返回枚举值给int类型
- **测试用例**:
  ```typescript
  enum IntegerEnum { A, B, C }
  function getEnumValue(): int {
      return IntegerEnum.B
  }
  console.log(getEnumValue())  // 1
  ```
- **预期结果**: 编译通过

---

## 5. 赋值类上下�?�?复合字面量上下文�?.1�?
### 5.1 数组字面量同类型
- **测试场景**: 数组字面量中元素类型匹配
- **测试用例**:
  ```typescript
  let str: string = "hello"
  let a: number[] = [str.length, 11]
  console.log(a[0])  // 5
  console.log(a[1])  // 11
  ```
- **预期结果**: 编译通过

### 5.2 对象字面量字段匹�?- **测试场景**: 对象字面量匹配接口定�?- **测试用例**:
  ```typescript
  interface I {
      f1: string
      f2: number
  }
  let obj: I = { f1: "a", f2: 1 }
  console.log(obj.f1)  // "a"
  ```
- **预期结果**: 编译通过

---

## 6. 字符串运算符上下文（6.2�?
### 6.1 整数+字符�?- **测试场景**: 整数与字符串使用 '+' 拼接
- **测试用例**:
  ```typescript
  console.log("" + 123)          // "123"
  console.log("value is " + 123) // "value is 123"
  console.log(15 + " steps")     // "15 steps"
  ```
- **预期结果**: 整数转换为十进制字符串后拼接

### 6.2 BigInt+字符�?- **测试场景**: BigInt与字符串拼接
- **测试用例**:
  ```typescript
  console.log("BigInt is " + 123n)  // "BigInt is 123"
  ```
- **预期结果**: BigInt转换为十进制字符�?
### 6.3 null+字符�?- **测试场景**: null与字符串拼接
- **测试用例**:
  ```typescript
  console.log("" + null)  // "null"
  ```
- **预期结果**: null转换为字符串 "null"

### 6.4 undefined+字符�?- **测试场景**: undefined与字符串拼接
- **测试用例**:
  ```typescript
  console.log("" + undefined)  // "undefined"
  ```
- **预期结果**: undefined转换为字符串 "undefined"

### 6.5 boolean+字符�?- **测试场景**: boolean值与字符串拼�?- **测试用例**:
  ```typescript
  console.log("" + true)   // "true"
  console.log("" + false)  // "false"
  ```
- **预期结果**: true�?true", false�?false"

### 6.6 浮点�?字符�?- **测试场景**: 浮点数与字符串拼�?- **测试用例**:
  ```typescript
  console.log("" + 3.14)    // "3.14"
  console.log("" + (-3.14)) // "-3.14"
  console.log("" + 0.0)     // "0"
  ```
- **预期结果**: 浮点数以十进制表示，不丢失信�?
### 6.7 string枚举+字符�?- **测试场景**: string基类型枚举值与字符串拼�?- **测试用例**:
  ```typescript
  enum StringEnum { A = "a", B = "b", C = "c" }
  console.log("" + StringEnum.A)  // "a"
  console.log("" + StringEnum.B)  // "b"
  ```
- **预期结果**: 枚举值为其string�?
### 6.8 nullish变量+字符�?- **测试场景**: 可能为null/undefined的变量与字符串拼�?- **测试用例**:
  ```typescript
  let x: string | null | undefined = null
  console.log("string is " + x)  // "string is null"
  x = undefined
  console.log("string is " + x)  // "string is undefined"
  ```
- **预期结果**: null�?null", undefined�?undefined"

### 6.9 引用类型+字符串（toString�?- **测试场景**: 引用类型通过toString()转换
- **测试用例**:
  ```typescript
  class Point {
      constructor(public x: int, public y: int) {}
      toString(): string {
          return `(${this.x},${this.y})`
      }
  }
  let p = new Point(1, 2)
  console.log("point: " + p)  // "point: (1,2)"
  ```
- **预期结果**: 调用toString()方法

### 6.10 整数枚举(非string�?+字符�?- **测试场景**: 整数枚举值通过toString()转换
- **测试用例**:
  ```typescript
  enum IntegerEnum { A, B, C }
  console.log("" + IntegerEnum.B)  // 调用 toString()
  ```
- **预期结果**: 调用枚举的toString()方法

### 6.11 char+字符�?- **测试场景**: char类型与字符串拼接
- **测试用例**:
  ```typescript
  let ch: char = c'A'
  console.log("char is " + ch)     // "char is A"
  console.log("" + 'a')            // "a"
  console.log("" + '\n')           // 换行字符拼接
  console.log("" + '\u0041')       // Unicode 'A'
  ```
- **预期结果**: char转为字符形式的字符串

### 6.12 各数值类�?字符串完整矩�?- **测试场景**: 所有整�?浮点类型与字符串拼接
- **测试用例**:
  ```typescript
  let bv: byte = 10
  let sv: short = 100
  let iv: int = 1000
  let lv: long = 10000
  let fv: float = 3.14f
  let dv: double = 3.14159

  console.log("byte: " + bv)    // "byte: 10"
  console.log("short: " + sv)   // "short: 100"
  console.log("int: " + iv)     // "int: 1000"
  console.log("long: " + lv)    // "long: 10000"
  console.log("float: " + fv)   // "float: 3.14"
  console.log("double: " + dv)  // "double: 3.14159"
  ```
- **预期结果**: 各类型均以十进制形式正确转换

### 6.13 特殊浮点�?字符�?- **测试场景**: Infinity/NaN与字符串拼接
- **测试用例**:
  ```typescript
  console.log("" + Infinity)    // "Infinity"
  console.log("" + -Infinity)   // "-Infinity"
  console.log("" + NaN)         // "NaN"
  ```
- **预期结果**: 转为对应字符�?
### 6.14 多次拼接与结合�?- **测试场景**: 连续 '+' 的求值顺�?- **测试用例**:
  ```typescript
  console.log("a" + 1 + "b" + 2)  // "a1b2"
  console.log(1 + 2 + "3")        // "33" (�?+2=3, 再拼"3")
  console.log("1" + 2 + 3)        // "123" (从左到右)
  ```
- **预期结果**: 按从左到右顺序求�?
---

## 7. 数值运算符上下文（6.3�?
### 7.1 byte+int隐式宽化
- **测试场景**: 不同大小整数类型的二元运�?- **测试用例**:
  ```typescript
  let b: byte = 1
  let i: int = 2
  let result: int = b + i  // byte→int
  console.log(result)  // 3
  ```
- **预期结果**: byte宽化为int，结果为int

### 7.2 short+long运算
- **测试场景**: short与long运算
- **测试用例**:
  ```typescript
  let s: short = 10
  let l: long = 100
  let result: long = s + l  // short→long
  console.log(result)  // 110
  ```
- **预期结果**: short宽化为long

### 7.3 int+double运算
- **测试场景**: int与double运算
- **测试用例**:
  ```typescript
  let i: int = 3
  let d: double = 2.5
  let result: double = i * d  // int→double
  console.log(result)  // 7.5
  ```
- **预期结果**: int宽化为double

### 7.4 一元负号byte
- **测试场景**: 对byte取负
- **测试用例**:
  ```typescript
  let b: byte = 1
  let result: int = -b  // byte提升为int
  console.log(result)  // -1
  ```
- **预期结果**: byte提升为int后取�?
### 7.5 枚举在数值上下文
- **测试场景**: 枚举值参与算术运�?- **测试用例**:
  ```typescript
  enum IntegerEnum { A, B, C }
  let result: int = IntegerEnum.B + 1
  console.log(result)  // 2
  ```
- **预期结果**: 枚举按基类型int处理

### 7.6 位运算byte|short
- **测试场景**: 位运算中的类型提�?- **测试用例**:
  ```typescript
  let b: byte = 5
  let s: short = 3
  let result: int = b | s  // 均提升为int
  console.log(result)  // 7
  ```
- **预期结果**: 均提升为int后运�?
---

## 8. 关系和相等操作数数值转换（6.3.1�?
### 8.1 int<long比较
- **测试场景**: int与long关系比较时的宽化
- **测试用例**:
  ```typescript
  let a: int = 1
  let b: long = 0
  let result: boolean = b < a  // a转为long
  console.log(result)  // false
  ```
- **预期结果**: int宽化为long后比�?
### 8.2 float>double比较
- **测试场景**: float与double关系比较
- **测试用例**:
  ```typescript
  let f: float = 3.14f
  let d: double = 3.15
  console.log(f > d)  // false
  ```
- **预期结果**: float宽化为double后比�?
### 8.3 int==double比较
- **测试场景**: int与double相等比较
- **测试用例**:
  ```typescript
  let i: int = 3
  let d: double = 3.0
  console.log(i == d)  // true
  ```
- **预期结果**: int宽化为double后比�?
### 8.4 枚举<int比较
- **测试场景**: 枚举值与int比较
- **测试用例**:
  ```typescript
  enum IntegerEnum { A, B, C }
  let result: boolean = IntegerEnum.A < 5
  console.log(result)  // true (0 < 5)
  ```
- **预期结果**: 枚举按基类型int比较

---

## 9. char关系和相等操作数转换�?.3.2�?
### 9.1 char<byte（两者转int�?- **测试场景**: char与byte关系比较
- **测试用例**:
  ```typescript
  function charCmpByte(c: char, b: byte): void {
      let result: boolean = c < b  // c和b都转为int
      console.log(result)
  }
  charCmpByte(c'a', 97)   // false ('a'=97, 97<97=false)
  charCmpByte(c'a', 98)   // true  ('a'=97, 97<98=true)
  charCmpByte(c'b', 97)   // false ('b'=98, 98<97=false)
  ```
- **预期结果**: char和byte都转为int后比�?
### 9.2 char<int（c转int�?- **测试场景**: char与int关系比较
- **测试用例**:
  ```typescript
  function charCmpInt(c: char, i: int): void {
      let result: boolean = c < i  // c转为int
      console.log(result)
  }
  charCmpInt(c'a', 100)  // true (97 < 100)
  ```
- **预期结果**: char转为int后比�?
### 9.3 char<long（c转long�?- **测试场景**: char与long关系比较
- **测试用例**:
  ```typescript
  function charCmpLong(c: char, l: long): void {
      let result: boolean = c < l  // c转为long
      console.log(result)
  }
  charCmpLong(c'a', 1000)  // true (97 < 1000)
  ```
- **预期结果**: char转为long后比�?
### 9.4 char<double（c转double�?- **测试场景**: char与double关系比较
- **测试用例**:
  ```typescript
  function charCmpDouble(c: char, d: double): void {
      let result: boolean = c < d  // c转为double
      console.log(result)
  }
  charCmpDouble(c'a', 100.0)  // true (97.0 < 100.0)
  ```
- **预期结果**: char转为double后比�?
### 9.5 char==byte
- **测试场景**: char与byte相等比较
- **测试用例**:
  ```typescript
  let c: char = c'a'  // 97
  let b: byte = 97
  console.log(c == b)  // true (都转为int)
  ```
- **预期结果**: 都转为int后比较，结果为true

### 9.6 char与char比较
- **测试场景**: 两个char变量比较
- **测试用例**:
  ```typescript
  let c1: char = c'a'
  let c2: char = c'b'
  console.log(c1 < c2)   // true
  console.log(c1 == c2)  // false
  console.log(c1 > c2)   // false
  ```
- **预期结果**: 同类型比�?
### 9.7 char<=float
- **测试场景**: char与float比较
- **测试用例**:
  ```typescript
  let c: char = c'a'    // 97
  let f: float = 100.0f
  console.log(c <= f)  // true (97.0 <= 100.0)
  ```
- **预期结果**: char转为float后比�?
---

## 10. 宽化数值转换（6.4.1�?
### 10.1 byte→short→int→long→float→double �?- **测试场景**: byte逐步宽化到double
- **测试用例**:
  ```typescript
  let b: byte = 42
  let s: short = b      // byte→short
  let i: int = b         // byte→int
  let l: long = b        // byte→long
  let f: float = b       // byte→float
  let d: double = b      // byte→double

  console.log(s)  // 42
  console.log(i)  // 42
  console.log(l)  // 42
  console.log(f)  // 42.0
  console.log(d)  // 42.0
  ```
- **预期结果**: 所有宽化值保持不�?
### 10.2 short→各更大类型
- **测试场景**: short宽化到所有更大类�?- **测试用例**:
  ```typescript
  let s: short = 1000
  let i: int = s
  let l: long = s
  let f: float = s
  let d: double = s
  console.log(i)  // 1000
  console.log(l)  // 1000
  console.log(f)  // 1000.0
  console.log(d)  // 1000.0
  ```
- **预期结果**: 值保�?
### 10.3 int→long/float/double
- **测试场景**: int宽化到更大类�?- **测试用例**:
  ```typescript
  let i: int = 100000
  let l: long = i
  let f: float = i
  let d: double = i
  console.log(l)  // 100000
  console.log(d)  // 100000.0
  ```
- **预期结果**: 值保�?
### 10.4 long→float/double
- **测试场景**: long宽化到浮�?- **测试用例**:
  ```typescript
  let l: long = 1000000
  let f: float = l
  let d: double = l
  console.log(d)  // 1000000.0
  ```
- **预期结果**: 值保�?
### 10.5 float→double
- **测试场景**: float宽化到double
- **测试用例**:
  ```typescript
  let f: float = 3.14f
  let d: double = f
  console.log(d)  // 3.14...
  ```
- **预期结果**: 值保�?
### 10.6 函数参数中的宽化
- **测试场景**: 实参到形参的宽化
- **测试用例**:
  ```typescript
  function foo(l: long): void {
      console.log(l)
  }
  function bar(d: double): void {
      console.log(d)
  }

  let b: byte = 1
  let s: short = 2
  let i: int = 3

  foo(b)  // byte→long: 1
  foo(s)  // short→long: 2
  foo(i)  // int→long: 3

  let f: float = 3.14f
  bar(i)  // int→double: 3.0
  bar(f)  // float→double: 3.14
  ```
- **预期结果**: 所有宽化正�?
### 10.7 边界值宽�?- **测试场景**: 边界值的宽化转换
- **测试用例**:
  ```typescript
  let bMax: byte = 127
  let bMin: byte = -128
  let lFromMax: long = bMax
  let lFromMin: long = bMin
  console.log(lFromMax)  // 127
  console.log(lFromMin)  // -128

  let iMax: int = 2147483647
  let lFromIntMax: long = iMax
  console.log(lFromIntMax)  // 2147483647
  ```
- **预期结果**: 边界值保�?
### 10.8 int→float精度损失
- **测试场景**: 大int值转float的IEEE 754舍入
- **测试用例**:
  ```typescript
  let i: int = 16777217  // 2^24 + 1
  let f: float = i       // IEEE 754舍入到最�?  console.log(f)          // 16777216.0 (精度损失)
  ```
- **预期结果**: IEEE 754舍入到最近模�?
### 10.9 负值宽化链
- **测试场景**: 负值在宽化链中保持
- **测试用例**:
  ```typescript
  let b: byte = -1  // 0xFF
  let s: short = b   // -1
  let i: int = s     // -1
  let l: long = i    // -1
  console.log(l)     // -1
  ```
- **预期结果**: 值始终为-1

---

## 11. 宽化数值到联合类型�?.4.2�?
### 11.1 数值字面量推断到联�?- **测试场景**: 数值字面量赋值给联合类型
- **测试用例**:
  ```typescript
  let u: byte | int = 256  // 256超出byte，推断为int
  console.log(u instanceof int)  // true
  ```
- **预期结果**: 字面量推断为int

### 11.2 子类型匹配联�?- **测试场景**: 已有变量赋值给联合类型，子类型匹配
- **测试用例**:
  ```typescript
  let i: int = 2
  let u: byte | int = i  // 子类型匹配，无需宽化
  console.log(u instanceof int)  // true
  ```
- **预期结果**: int是byte|int的子类型，直接匹�?
### 11.3 short宽化到联�?- **测试场景**: short赋值给byte|int联合
- **测试用例**:
  ```typescript
  let s: short = 1
  let u: byte | int = s  // short→int宽化
  console.log(u instanceof int)  // true
  ```
- **预期结果**: short宽化为联合中的int

### 11.4 联合中多个更大类型歧�?- **测试场景**: int赋值给long|double联合（歧义）
- **测试用例**:
  ```typescript
  // let u: long | double = intValue  // compile-time error: 歧义
  ```
- **预期结果**: 编译失败，存在多条宽化路�?
---

## 12. 枚举到数值类型转换（6.4.3�?
### 12.1 整数枚举→int
- **测试场景**: 整数枚举值赋给int
- **测试用例**:
  ```typescript
  enum IntegerEnum { A, B, C }
  let int_enum: IntegerEnum = IntegerEnum.B
  let int_value: int = int_enum  // int_value = 1
  console.log(int_value)  // 1
  ```
- **预期结果**: 值为1

### 12.2 整数枚举→double
- **测试场景**: 整数枚举值赋给double
- **测试用例**:
  ```typescript
  enum IntegerEnum { A, B, C }
  let d: double = IntegerEnum.C  // 2.0
  console.log(d)  // 2
  ```
- **预期结果**: 值为2.0

### 12.3 double枚举→double
- **测试场景**: double基类型枚举赋值给double
- **测试用例**:
  ```typescript
  enum DoubleEnum: double { A = 1.0, B = 2.0, C = 3.141592653589 }
  let d_enum: DoubleEnum = DoubleEnum.A
  let d_value: double = d_enum
  console.log(d_value)  // 1.0
  ```
- **预期结果**: 值为1.0

---

## 13. 枚举到string类型转换�?.4.4�?
### 13.1 string枚举→string
- **测试场景**: string基类型枚举赋值给string
- **测试用例**:
  ```typescript
  enum StringEnum { A = "a", B = "b", C = "c" }
  let s_enum: StringEnum = StringEnum.A
  let s: string = s_enum
  console.log(s)  // "a"
  ```
- **预期结果**: 值为"a"

### 13.2 string枚举→string联合
- **测试场景**: string枚举赋值给含string的联合类�?- **测试用例**:
  ```typescript
  enum StringEnum { A = "a", B = "b", C = "c" }
  let s_enum: StringEnum = StringEnum.A
  let u: string | number = s_enum
  console.log(u)  // "a"
  ```
- **预期结果**: 值为"a"

---

## 14. 数值强制转换（6.5�?
### 14.1 double.toInt正�?- **测试场景**: 正浮点数转int
- **测试用例**:
  ```typescript
  let pi = 3.14
  let result: int = pi.toInt()
  console.log(result)  // 3
  ```
- **预期结果**: 向零舍入，结果为3

### 14.2 double.toInt负�?- **测试场景**: 负浮点数转int
- **测试用例**:
  ```typescript
  let neg = -3.14
  let result: int = neg.toInt()
  console.log(result)  // -3
  ```
- **预期结果**: 向零舍入，结果为-3

### 14.3 NaN.toInt
- **测试场景**: NaN转int
- **测试用例**:
  ```typescript
  let nan_val: double = NaN
  let result: int = nan_val.toInt()
  console.log(result)  // 0
  ```
- **预期结果**: 结果�?

### 14.4 正无�?toInt
- **测试场景**: 正无穷转int
- **测试用例**:
  ```typescript
  let inf: double = Infinity
  let result: int = inf.toInt()
  console.log(result)  // 2147483647 (int最大�?
  ```
- **预期结果**: int最大�?
### 14.5 负无�?toInt
- **测试场景**: 负无穷转int
- **测试用例**:
  ```typescript
  let neg_inf: double = -Infinity
  let result: int = neg_inf.toInt()
  console.log(result)  // -2147483648 (int最小�?
  ```
- **预期结果**: int最小�?
### 14.6 double.toByte两步转换
- **测试场景**: 浮点→byte的两步转�?先int再byte)
- **测试用例**:
  ```typescript
  let val: double = 65.7
  let result: byte = val.toByte()
  console.log(result)  // 65
  ```
- **预期结果**: 先toInt()=65，再转byte=65

### 14.7 NaN.toByte
- **测试场景**: NaN转byte
- **测试用例**:
  ```typescript
  let nan_val: double = NaN
  let result: byte = nan_val.toByte()
  console.log(result)  // 0
  ```
- **预期结果**: 先toInt()=0，再byte=0

### 14.8 int→byte截断
- **测试场景**: 整数到更小整数的截断
- **测试用例**:
  ```typescript
  console.log((65).toByte())    // 65
  console.log((255).toByte())   // -1
  console.log((256).toByte())   // 0
  console.log((128).toByte())   // -128 (变号)
  console.log((-1).toByte())    // -1
  console.log((127).toByte())   // 127
  console.log((-128).toByte())  // -128
  ```
- **预期结果**: 丢弃高位，保留最�?�?
### 14.9 int→short截断
- **测试场景**: int到short的截�?- **测试用例**:
  ```typescript
  console.log((1000).toShort())    // 1000
  console.log((32768).toShort())   // -32768 (变号)
  console.log((32767).toShort())   // 32767
  ```
- **预期结果**: 丢弃高位，保留最�?6�?
### 14.10 long→int截断
- **测试场景**: long到int的截�?- **测试用例**:
  ```typescript
  let l: long = 100000
  let i: int = l.toInt()
  console.log(i)  // 100000
  ```
- **预期结果**: 截断�?2�?
### 14.11 往返一致�?- **测试场景**: byte→int→byte 往�?- **测试用例**:
  ```typescript
  let b: byte = 42
  let i: int = b          // 隐式宽化
  let b2: byte = i.toByte()  // 显式截断
  console.log(b2)  // 42
  ```
- **预期结果**: 往返后值不�?
### 14.12 double→float精度/范围
- **测试场景**: double到float的舍�?- **测试用例**:
  ```typescript
  let d: double = 3.141592653589793
  let f: float = d.toFloat()
  console.log(f)  // IEEE 754舍入后的float
  ```
- **预期结果**: IEEE 754舍入

### 14.13 NaN/Infinity float转换
- **测试场景**: 特殊浮点值double→float
- **测试用例**:
  ```typescript
  let nan_d: double = NaN
  let inf_d: double = Infinity
  let ninf_d: double = -Infinity

  console.log(nan_d.toFloat())   // NaN
  console.log(inf_d.toFloat())   // Infinity
  console.log(ninf_d.toFloat())  // -Infinity
  ```
- **预期结果**: NaN→NaN, Infinity→Infinity, -Infinity�?Infinity

### 14.14 正值变负值（符号变化�?- **测试场景**: 截断导致符号变化
- **测试用例**:
  ```typescript
  console.log((128).toByte())    // -128 (正值变�?
  console.log((-129).toByte())   // 127 (负值变�?
  console.log((32768).toShort()) // -32768 (正值变�?
  ```
- **预期结果**: 截断可能改变符号

---

## 15. char类型与字符串拼接（补充）

### 15.1 char+字符�?- **测试场景**: char值通过引用类型toString()与字符串拼接
- **测试用例**:
  ```typescript
  let ch: char = c'A'
  console.log("char: " + ch)   // "char: A"
  console.log("" + 'z')        // "z"
  ```
- **预期结果**: char转为单字符字符串后拼�?
### 15.2 char特殊字符拼接
- **测试场景**: 特殊char值与字符串拼�?- **测试用例**:
  ```typescript
  let ch0: char = c'\0'
  let chn: char = c'\n'
  let chu: char = c'\u4e2d'  // '�?
  console.log("" + ch0)   // null字符拼接
  console.log("" + chn)   // 换行拼接
  console.log("" + chu)   // "�?
  ```
- **预期结果**: 各char值正确转为字符串

---

## 16. char类型隐式转换限制（补充）

### 16.1 char不能隐式转byte
- **测试场景**: char到byte的隐式转�?- **测试用例**:
  ```typescript
  // let ch: char = c'a'
  // let b: byte = ch  // compile-time error
  ```
- **预期结果**: 编译失败，char不能隐式转byte

### 16.2 char不能隐式转string
- **测试场景**: char到string的隐式转�?- **测试用例**:
  ```typescript
  // let ch: char = c'a'
  // let s: string = ch  // compile-time error
  ```
- **预期结果**: 编译失败

### 16.3 int不能隐式转char
- **测试场景**: int到char的隐式转�?- **测试用例**:
  ```typescript
  // let i: int = 97
  // let c: char = i  // compile-time error
  ```
- **预期结果**: 编译失败

### 16.4 string不能隐式转char
- **测试场景**: string到char的隐式转�?- **测试用例**:
  ```typescript
  // let s: string = "a"
  // let c: char = s  // compile-time error
  ```
- **预期结果**: 编译失败

---

## 测试优先�?
### P0 - 核心功能（必须测试）
- 宽化数值转换完整矩�?(byte→short→int→long→float→double)
- 字符串拼接基本类�?(int/null/boolean/float+string)
- char关系/相等比较 (char<byte, char<int, char==byte)
- double.toInt 基本值与特殊�?(NaN/Infinity)
- int→byte 截断与符号变�?- 枚举到数�?string转换

### P1 - 重要功能（应该测试）
- 所有字符串拼接场景 (char/long/byte/short/Infinity/NaN)
- 数值运算符上下文隐式宽�?- 关系/相等比较数值宽�?- 宽化到联合类�?- 数值强制转换边�?(byte/short/long)
- char隐式转换限制

### P2 - 边界情况（可以测试）
- 浮点精度边界 (int→float精度损失)
- 告警场景
- 跨特性集成场�?- Unicode char值拼�?
## 测试覆盖率目�?
| 功能模块 | 覆盖率目�?|
|---------|-----------|
| 赋值类上下�?5种子上下�? | 100% |
| 字符串运算符上下�?| 100% |
| 数值运算符上下�?| 100% |
| char关系/相等转换 | 100% |
| 宽化数值转换矩�?| 100% |
| 宽化到联合类�?| 100% |
| 枚举到数�?string | 100% |
| 数值强制转�?| 100% |
| char类型补充 | 100% |
| 错误场景 | 100% |

## 关键规则验证

### 规则 1: 宽化方向唯一�?- **规则**: 宽化只能从小类型到大类型
- **测试**: �?10.x, FAIL_070~FAIL_080

### 规则 2: 字符串拼接触发条�?- **规则**: '+' 运算符一侧为string时触�?- **测试**: �?6.x

### 规则 3: char比较宽化目标
- **规则**: char与byte/char/int比较时转int，与其他数值比较时转对方类�?- **测试**: �?9.x

### 规则 4: 强制转换不抛运行时异�?- **规则**: 所有数值强制转换永不抛异常
- **测试**: �?14.x

### 规则 5: 枚举转换基类型约�?- **规则**: 数值枚举只能转数值，string枚举只能转string
- **测试**: �?12.x, 13.x, FAIL_100~FAIL_110

### 规则 6: char不能隐式转为其他类型（比较除外）
- **规则**: char只在关系/相等比较中隐式宽化，不能隐式赋值给其他类型
- **测试**: �?16.x, FAIL_081~FAIL_085

## 注意事项

1. **char类型特殊�?*: char只在关系/相等比较中支持隐式宽化（到int或另一操作数类型），不能在赋�?声明上下文中隐式转换为byte/short/int/string
2. **字符串拼�?*: char与string使用'+'时，char通过toString()转换为字符串
3. **截断与变�?*: 整数到更小整数时丢弃高位，可能导致符号变�?4. **IEEE 754**: 浮点转整数使用向零舍入，宽化到float使用舍入到最�?5. **联合类型宽化歧义**: 当联合类型中有多个更大的数值类型时，无法确定宽化目标，应编译失�?