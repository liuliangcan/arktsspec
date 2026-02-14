# ArkTS Expressions 测试设计脑图

## 1. 运算符优先级测试

### 1.1 优先级1：成员访问/调用/递增递减
- **测试场景**: 测试最高优先级运算符
- **测试用例**:
  ```typescript
  class Test {
    value: number = 10

    method(): number {
      return this.value
    }
  }

  function testOperatorPrecedence1(): void {
    let obj: Test = new Test()
    let x: number = obj.value
    let y: number = obj.method()
    let z: number = obj.value++

    console.log("x = " + x)  // 10
    console.log("y = " + y)  // 10
    console.log("z = " + z)  // 10
    console.log("obj.value = " + obj.value)  // 11
  }

  testOperatorPrecedence1()
  ```
- **预期结果**: 成员访问和调用优先级最高，先执行

### 1.2 优先级2：一元运算符
- **测试场景**: 测试一元运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence2(): void {
    let x: number = 5
    let y: number = ++x
    let z: number = -x
    let flag: boolean = !true

    console.log("x = " + x)  // 6
    console.log("y = " + y)  // 6
    console.log("z = " + z)  // -6
    console.log("flag = " + flag)  // false
  }

  testOperatorPrecedence2()
  ```
- **预期结果**: 一元运算符优先级正确，右结合

### 1.3 优先级3：指数运算符
- **测试场景**: 测试指数运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence3(): void {
    let x: number = 2 ** 3
    let y: number = 2 ** 3 ** 2  // 右结合：2 ** (3 ** 2) = 2 ** 9 = 512

    console.log("x = " + x)  // 8
    console.log("y = " + y)  // 512
  }

  testOperatorPrecedence3()
  ```
- **预期结果**: 指数运算符右结合，优先级正确

### 1.4 优先级4：乘除模
- **测试场景**: 测试乘除模运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence4(): void {
    let a: number = 10
    let b: number = 3
    let x: number = a * b + 5  // 先乘后加：30 + 5 = 35
    let y: number = a / b - 2  // 先除后减：3 - 2 = 1 (整数除法)
    let z: number = a % b + 1  // 先取模后加：1 + 1 = 2

    console.log("x = " + x)  // 35
    console.log("y = " + y)  // 1
    console.log("z = " + z)  // 2
  }

  testOperatorPrecedence4()
  ```
- **预期结果**: 乘除模优先级高于加减

### 1.5 优先级5：加减
- **测试场景**: 测试加减运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence5(): void {
    let x: number = 5 + 3 * 2  // 先乘后加：5 + 6 = 11
    let y: number = 10 - 5 / 2  // 先除后减：10 - 2 = 8 (整数除法)

    console.log("x = " + x)  // 11
    console.log("y = " + y)  // 8
  }

  testOperatorPrecedence5()
  ```
- **预期结果**: 加减优先级低于乘除模

### 1.6 优先级6：位移运算符
- **测试场景**: 测试位移运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence6(): void {
    let x: number = 5 << 1 + 1  // 先加后移位：5 << 2 = 20
    let y: number = 10 >> 2 * 1  // 先乘后移位：10 >> 2 = 2

    console.log("x = " + x)  // 20
    console.log("y = " + y)  // 2
  }

  testOperatorPrecedence6()
  ```
- **预期结果**: 位移运算符优先级正确

### 1.7 优先级7：比较运算符
- **测试场景**: 测试比较运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence7(): void {
    let a: number = 5
    let b: number = 10
    let x: boolean = a + 5 < b  // 先加后比较：10 < 10 = false
    let y: boolean = a * 2 >= b  // 先乘后比较：10 >= 10 = true

    console.log("x = " + x)  // false
    console.log("y = " + y)  // true
  }

  testOperatorPrecedence7()
  ```
- **预期结果**: 比较运算符优先级低于算术运算

### 1.8 优先级8：相等性运算符
- **测试场景**: 测试相等性运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence8(): void {
    let x: boolean = 5 + 5 == 10  // 先加后比较：10 == 10 = true
    let y: boolean = 10 - 5 != 5  // 先减后比较：5 != 5 = false

    console.log("x = " + x)  // true
    console.log("y = " + y)  // false
  }

  testOperatorPrecedence8()
  ```
- **预期结果**: 相等性运算符优先级低于比较运算符

### 1.9 优先级9-11：位运算符
- **测试场景**: 测试位运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence9(): void {
    let a: number = 5  // 101
    let b: number = 3  // 011
    let x: number = a & b | 1  // 先与后或：1 | 1 = 1
    let y: number = a ^ b & 1  // 先与后异或：6 ^ 1 = 7

    console.log("x = " + x)  // 1
    console.log("y = " + y)  // 7
  }

  testOperatorPrecedence9()
  ```
- **预期结果**: 位运算符优先级正确

### 1.10 优先级12-13：逻辑运算符
- **测试场景**: 测试逻辑运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence10(): void {
    let a: boolean = true
    let b: boolean = false
    let x: boolean = a && b || true  // 先与后或：false || true = true
    let y: boolean = a || b && false  // 先与后或：true || false = true

    console.log("x = " + x)  // true
    console.log("y = " + y)  // true
  }

  testOperatorPrecedence10()
  ```
- **预期结果**: 逻辑运算符优先级正确，短路求值

### 1.11 优先级14：空值合并
- **测试场景**: 测试空值合并运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence11(): void {
    let value: string | null = null
    let x: string = value ?? "default"
    let y: string = value ?? "a" ?? "b"  // 链式合并

    console.log("x = " + x)  // default
    console.log("y = " + y)  // a
  }

  testOperatorPrecedence11()
  ```
- **预期结果**: 空值合并优先级正确

### 1.12 优先级15：三元运算符
- **测试场景**: 测试三元运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence12(): void {
    let condition: boolean = true
    let x: number = condition ? 1 : 0
    let y: number = condition ? 1 + 2 : 3 + 4  // 表达式内部优先级

    console.log("x = " + x)  // 1
    console.log("y = " + y)  // 3
  }

  testOperatorPrecedence12()
  ```
- **预期结果**: 三元运算符优先级正确，右结合

### 1.13 优先级16：赋值运算符
- **测试场景**: 测试赋值运算符优先级
- **测试用例**:
  ```typescript
  function testOperatorPrecedence13(): void {
    let x: number = 5
    x += 3  // x = 8
    x *= 2  // x = 16

    console.log("x = " + x)  // 16
  }

  testOperatorPrecedence13()
  ```
- **预期结果**: 赋值运算符优先级最低

### 1.14 左结合运算符测试
- **测试场景**: 测试左结合运算符
- **测试用例**:
  ```typescript
  function testLeftAssociativity(): void {
    let x: number = 10 - 5 - 2  // (10 - 5) - 2 = 3
    let y: number = 10 / 2 / 2  // (10 / 2) / 2 = 2 (整数除法)

    console.log("x = " + x)  // 3
    console.log("y = " + y)  // 2
  }

  testLeftAssociativity()
  ```
- **预期结果**: 左结合运算符从左到右计算

### 1.15 右结合运算符测试
- **测试场景**: 测试右结合运算符
- **测试用例**:
  ```typescript
  function testRightAssociativity(): void {
    let x: number = 2 ** 3 ** 2  // 2 ** (3 ** 2) = 512
    let y: number = 5
    let z: number = y += 5  // 先赋值再返回

    console.log("x = " + x)  // 512
    console.log("y = " + y)  // 10
    console.log("z = " + z)  // 10
  }

  testRightAssociativity()
  ```
- **预期结果**: 右结合运算符从右到左计算

---

## 2. 主要表达式(Primary Expressions)测试

### 2.1 整数字面量
- **测试场景**: 测试整数字面量
- **测试用例**:
  ```typescript
  function testIntegerLiterals(): void {
    let pos: number = 42
    let neg: number = -42
    let zero: number = 0
    let large: number = 2147483647

    console.log("pos = " + pos)
    console.log("neg = " + neg)
    console.log("zero = " + zero)
    console.log("large = " + large)
  }

  testIntegerLiterals()
  ```
- **预期结果**: 整数字面量正确解析

### 2.2 浮点数字面量
- **测试场景**: 测试浮点数字面量
- **测试用例**:
  ```typescript
  function testFloatLiterals(): void {
    let pos: number = 3.14
    let neg: number = -3.14
    let scientific: number = 1.23e10
    let tiny: number = 1.23e-10

    console.log("pos = " + pos)
    console.log("neg = " + neg)
    console.log("scientific = " + scientific)
    console.log("tiny = " + tiny)
  }

  testFloatLiterals()
  ```
- **预期结果**: 浮点数字面量正确解析

### 2.3 字符串字面量
- **测试场景**: 测试字符串字面量
- **测试用例**:
  ```typescript
  function testStringLiterals(): void {
    let empty: string = ""
    let single: string = "a"
    let multi: string = "hello"
    let special: string = "hello\nworld"
    let unicode: string = "你好"

    console.log("empty = '" + empty + "'")
    console.log("single = '" + single + "'")
    console.log("multi = '" + multi + "'")
    console.log("special = '" + special + "'")
    console.log("unicode = '" + unicode + "'")
  }

  testStringLiterals()
  ```
- **预期结果**: 字符串字面量正确解析

### 2.4 布尔字面量
- **测试场景**: 测试布尔字面量
- **测试用例**:
  ```typescript
  function testBooleanLiterals(): void {
    let t: boolean = true
    let f: boolean = false

    console.log("t = " + t)
    console.log("f = " + f)
  }

  testBooleanLiterals()
  ```
- **预期结果**: 布尔字面量正确解析

### 2.5 特殊字面量
- **测试场景**: 测试 null 和 undefined 字面量
- **测试用例**:
  ```typescript
  function testSpecialLiterals(): void {
    let n: null = null
    let u: undefined = undefined

    console.log("n is null: " + (n === null))
    console.log("u is undefined: " + (u === undefined))
  }

  testSpecialLiterals()
  ```
- **预期结果**: 特殊字面量正确解析

### 2.6 this表达式
- **测试场景**: 在类方法中使用this
- **测试用例**:
  ```typescript
  class Example {
    private field: string = "value"

    public method(): string {
      return this.field
    }

    public setField(newValue: string): void {
      this.field = newValue
    }
  }

  function testThisExpression(): void {
    let obj: Example = new Example()
    let result: string = obj.method()

    console.log("result = " + result)  // value

    obj.setField("new value")
    result = obj.method()
    console.log("result after change = " + result)  // new value
  }

  testThisExpression()
  ```
- **预期结果**: this正确引用当前实例

### 2.7 super表达式
- **测试场景**: 使用super调用父类方法
- **测试用例**:
  ```typescript
  class Parent {
    public greet(): string {
      return "Hello"
    }

    public getValue(): number {
      return 10
    }
  }

  class Child extends Parent {
    public greet(): string {
      return super.greet() + " World"
    }

    public getDoubleValue(): number {
      return super.getValue() * 2
    }
  }

  function testSuperExpression(): void {
    let child: Child = new Child()
    let result: string = child.greet()
    let value: number = child.getDoubleValue()

    console.log("result = " + result)  // Hello World
    console.log("value = " + value)  // 20
  }

  testSuperExpression()
  ```
- **预期结果**: super正确调用父类方法

### 2.8 标识符表达式
- **测试场景**: 使用标识符引用变量
- **测试用例**:
  ```typescript
  function testIdentifierExpression(): void {
    let x: number = 42
    let y: number = x
    let z: number = y

    console.log("x = " + x)
    console.log("y = " + y)
    console.log("z = " + z)
  }

  testIdentifierExpression()
  ```
- **预期结果**: 标识符正确引用变量

---

## 3. 一元表达式(Unary Expressions)测试

### 3.1 前置递增
- **测试场景**: 测试前置递增运算符
- **测试用例**:
  ```typescript
  function testPreIncrement(): void {
    let x: number = 5
    let y: number = ++x  // x先变为6，然后返回6

    console.log("x = " + x)  // 6
    console.log("y = " + y)  // 6
  }

  testPreIncrement()
  ```
- **预期结果**: y = 6, x = 6

### 3.2 后置递增
- **测试场景**: 测试后置递增运算符
- **测试用例**:
  ```typescript
  function testPostIncrement(): void {
    let x: number = 5
    let y: number = x++  // 先返回5，然后x变为6

    console.log("x = " + x)  // 6
    console.log("y = " + y)  // 5
  }

  testPostIncrement()
  ```
- **预期结果**: y = 5, x = 6

### 3.3 前置递减
- **测试场景**: 测试前置递减运算符
- **测试用例**:
  ```typescript
  function testPreDecrement(): void {
    let x: number = 5
    let y: number = --x  // x先变为4，然后返回4

    console.log("x = " + x)  // 4
    console.log("y = " + y)  // 4
  }

  testPreDecrement()
  ```
- **预期结果**: y = 4, x = 4

### 3.4 后置递减
- **测试场景**: 测试后置递减运算符
- **测试用例**:
  ```typescript
  function testPostDecrement(): void {
    let x: number = 5
    let y: number = x--  // 先返回5，然后x变为4

    console.log("x = " + x)  // 4
    console.log("y = " + y)  // 5
  }

  testPostDecrement()
  ```
- **预期结果**: y = 5, x = 4

### 3.5 正号运算符
- **测试场景**: 测试正号运算符
- **测试用例**:
  ```typescript
  function testUnaryPlus(): void {
    let x: number = -5
    let y: number = +x  // y = -5

    console.log("x = " + x)
    console.log("y = " + y)
  }

  testUnaryPlus()
  ```
- **预期结果**: 正号运算符不改变符号

### 3.6 负号运算符
- **测试场景**: 测试负号运算符
- **测试用例**:
  ```typescript
  function testUnaryMinus(): void {
    let x: number = 5
    let y: number = -x  // y = -5

    console.log("x = " + x)
    console.log("y = " + y)
  }

  testUnaryMinus()
  ```
- **预期结果**: 负号运算符改变符号

### 3.7 逻辑非
- **测试场景**: 测试逻辑非运算符
- **测试用例**:
  ```typescript
  function testLogicalNot(): void {
    let a: boolean = true
    let b: boolean = !a  // b = false
    let c: boolean = !b  // c = true

    console.log("a = " + a)
    console.log("b = " + b)
    console.log("c = " + c)
  }

  testLogicalNot()
  ```
- **预期结果**: 逻辑非正确反转布尔值

### 3.8 位取反
- **测试场景**: 测试位取反运算符
- **测试用例**:
  ```typescript
  function testBitwiseNot(): void {
    let x: number = 5   // binary: 101
    let y: number = ~x  // binary: ~101

    console.log("x = " + x)
    console.log("y = " + y)
  }

  testBitwiseNot()
  ```
- **预期结果**: 位取反正确执行

### 3.9 typeof运算符
- **测试场景**: 测试typeof运算符
- **测试用例**:
  ```typescript
  function testTypeof(): void {
    let num: number = 42
    let str: string = "hello"
    let bool: boolean = true
    let n: null = null
    let u: undefined = undefined

    console.log("typeof num = " + typeof num)   // "number"
    console.log("typeof str = " + typeof str)   // "string"
    console.log("typeof bool = " + typeof bool)  // "boolean"
    console.log("typeof n = " + typeof n)       // "object"
    console.log("typeof u = " + typeof u)       // "undefined"
  }

  testTypeof()
  ```
- **预期结果**: typeof返回正确的类型字符串

---

## 4. 二元表达式(Binary Expressions)测试

### 4.1 加法运算符
- **测试场景**: 测试加法运算符
- **测试用例**:
  ```typescript
  function testAddition(): void {
    let a: number = 10
    let b: number = 3
    let sum: number = a + b  // 13
    let str: string = "hello" + " world"  // "hello world"

    console.log("sum = " + sum)
    console.log("str = " + str)
  }

  testAddition()
  ```
- **预期结果**: 加法运算符正确执行

### 4.2 减法运算符
- **测试场景**: 测试减法运算符
- **测试用例**:
  ```typescript
  function testSubtraction(): void {
    let a: number = 10
    let b: number = 3
    let diff: number = a - b  // 7

    console.log("diff = " + diff)
  }

  testSubtraction()
  ```
- **预期结果**: 减法运算符正确执行

### 4.3 乘法运算符
- **测试场景**: 测试乘法运算符
- **测试用例**:
  ```typescript
  function testMultiplication(): void {
    let a: number = 10
    let b: number = 3
    let product: number = a * b  // 30

    console.log("product = " + product)
  }

  testMultiplication()
  ```
- **预期结果**: 乘法运算符正确执行

### 4.4 除法运算符
- **测试场景**: 测试除法运算符
- **测试用例**:
  ```typescript
  function testDivision(): void {
    let a: number = 10
    let b: number = 3
    let quotient: number = a / b  // 3 (整数除法)

    console.log("quotient = " + quotient)
  }

  testDivision()
  ```
- **预期结果**: 除法运算符正确执行（整数除法）

### 4.5 取模运算符
- **测试场景**: 测试取模运算符
- **测试用例**:
  ```typescript
  function testModulo(): void {
    let a: number = 10
    let b: number = 3
    let remainder: number = a % b  // 1

    console.log("remainder = " + remainder)
  }

  testModulo()
  ```
- **预期结果**: 取模运算符正确执行

### 4.6 指数运算符
- **测试场景**: 测试指数运算符
- **测试用例**:
  ```typescript
  function testExponentiation(): void {
    let a: number = 2
    let b: number = 3
    let power: number = a ** b  // 8

    console.log("power = " + power)
  }

  testExponentiation()
  ```
- **预期结果**: 指数运算符正确执行

### 4.7 比较运算符
- **测试场景**: 测试比较运算符
- **测试用例**:
  ```typescript
  function testComparisonOperators(): void {
    let a: number = 5
    let b: number = 10

    let lt: boolean = a < b     // true
    let le: boolean = a <= b    // true
    let gt: boolean = a > b     // false
    let ge: boolean = a >= b    // false

    console.log("lt = " + lt)
    console.log("le = = " + le)
    console.log("gt = " + gt)
    console.log("ge = " + ge)
  }

  testComparisonOperators()
  ```
- **预期结果**: 比较运算符正确执行

### 4.8 宽松相等
- **测试场景**: 测试宽松相等运算符
- **测试用例**:
  ```typescript
  function testLooseEquality(): void {
    let eq1: boolean = 5 == 5         // true
    let eq2: boolean = 5 == "5"       // true (类型转换)
    let eq3: boolean = null == undefined  // true

    console.log("eq1 = " + eq1)
    console.log("eq2 = " + eq2)
    console.log("eq3 = " + eq3)
  }

  testLooseEquality()
  ```
- **预期结果**: 宽松相等进行类型转换后比较

### 4.9 严格相等
- **测试场景**: 测试严格相等运算符
- **测试用例**:
  ```typescript
  function testStrictEquality(): void {
    let eq1: boolean = 5 === 5        // true
    let eq2: boolean = 5 === "5"      // false (类型不同)
    let eq3: boolean = null === undefined  // false

    console.log("eq1 = " + eq1)
    console.log("eq2 = " + eq2)
    console.log("eq3 = " + eq3)
  }

  testStrictEquality()
  ```
- **预期结果**: 严格相等不进行类型转换

### 4.10 逻辑与
- **测试场景**: 测试逻辑与运算符
- **测试用例**:
  ```typescript
  function testLogicalAnd(): void {
    let a: boolean = true
    let b: boolean = false
    let result: boolean = a && b  // false

    console.log("result = " + result)
  }

  testLogicalAnd()
  ```
- **预期结果**: 逻辑与正确执行，短路求值

### 4.11 逻辑或
- **测试场景**: 测试逻辑或运算符
- **测试用例**:
  ```typescript
  function testLogicalOr(): void {
    let a: boolean = true
    let b: boolean = false
    let result: boolean = a || b  // true

    console.log("result = " + result)
  }

  testLogicalOr()
  ```
- **预期结果**: 逻辑或正确执行，短路求值

### 4.12 位运算符
- **测试场景**: 测试位运算符
- **测试用例**:
  ```typescript
  function testBitwiseOperators(): void {
    let a: number = 5  // 101
    let b: number = 3  // 011

    let and: number = a & b     // 001 (1)
    let or: number = a | b      // 111 (7)
    let xor: number = a ^ b     // 110 (6)
    let left: number = a << 1   // 1010 (10)
    let right: number = a >> 1  // 10 (2)
    let uright: number = a >>> 1 // 10 (2)

    console.log("and = " + and)
    console.log("or = " + or)
    console.log("xor = " + xor)
    console.log("left = " + left)
    console.log("right = " + right)
    console.log("uright = " + uright)
  }

  testBitwiseOperators()
  ```
- **预期结果**: 位运算符正确执行

---

## 5. 条件表达式(Conditional Expression)测试

### 5.1 基本三元运算
- **测试场景**: 测试基本三元运算符
- **测试用例**:
  ```typescript
  function testTernaryOperator(): void {
    let condition: boolean = true
    let result: string = condition ? "yes" : "no"

    console.log("result = " + result)  // yes

    condition = false
    result = condition ? "yes" : "no"
    console.log("result = " + result)  // no
  }

  testTernaryOperator()
  ```
- **预期结果**: 三元运算符正确执行

### 5.2 嵌套三元运算
- **测试场景**: 测试嵌套三元运算符
- **测试用例**:
  ```typescript
  function testNestedTernary(): void {
    let x: number = 5
    let result: string = x > 0 ? "positive" : (x < 0 ? "negative" : "zero")

    console.log("result = " + result)  // positive

    x = 0
    result = x > 0 ? "positive" : (x < 0 ? "negative" : "zero")
    console.log("result = " + result)  // zero

    x = -5
    result = x > 0 ? "positive" : (x < 0 ? "negative" : "zero")
    console.log("result = " + result)  // negative
  }

  testNestedTernary()
  ```
- **预期结果**: 嵌套三元运算符正确执行

### 5.3 同类型分支推断
- **测试场景**: 测试同类型分支的类型推断
- **测试用例**:
  ```typescript
  function testSameTypeInference(): void {
    let condition: boolean = true
    let a: number = condition ? 1 : 2  // Type: number
    let b: string = condition ? "one" : "two"  // Type: string

    console.log("a = " + a)
    console.log("b = " + b)
  }

  testSameTypeInference()
  ```
- **预期结果**: 同类型分支推断为共同类型

### 5.4 不同类型分支推断
- **测试场景**: 测试不同类型分支的类型推断
- **测试用例**:
  ```typescript
  function testDifferentTypeInference(): void {
    let condition: boolean = true
    let a: number = condition ? 3 : 3.14  // Type: number
    let b: number | string = condition ? 1 : "one"  // Type: number | string

    console.log("a = " + a)
    console.log("b = " + b)
  }

  testDifferentTypeInference()
  ```
- **预期结果**: 不同类型分支推断为联合类型

---

## 6. 赋值表达式(Assignment Expression)测试

### 6.1 简单赋值
- **测试场景**: 测试简单赋值运算符
- **测试用例**:
  ```typescript
  function testSimpleAssignment(): void {
    let x: number = 5
    console.log("x before = " + x)  // 5

    x = 10
    console.log("x after = " + x)  // 10
  }

  testSimpleAssignment()
  ```
- **预期结果**: 简单赋值正确执行

### 6.2 链式赋值
- **测试场景**: 测试链式赋值
- **测试用例**:
  ```typescript
  function testChainedAssignment(): void {
    let x: number = 0
    let y: number = 0
    let z: number = 0

    x = y = z = 10  // x = 10, y = 10, z = 10

    console.log("x = " + x)
    console.log("y = " + y)
    console.log("z = " + z)
  }

  testChainedAssignment()
  ```
- **预期结果**: 链式赋值正确执行

### 6.3 复合赋值运算符
- **测试场景**: 测试复合赋值运算符
- **测试用例**:
  ```typescript
  function testCompoundAssignment(): void {
    let x: number = 10

    x += 5   // x = x + 5 = 15
    console.log("x after += = " + x)

    x -= 3   // x = x - 3 = 12
    console.log("x after -= = " + x)

    x *= 2   // x = x * 2 = 24
    console.log("x after *= = " + x)

    x /= 4   // x = x / 4 = 6 (整数除法)
    console.log("x after /= = " + x)

    x %= 3   // x = x % 3 = 0
    console.log("x after %= = " + x)
  }

  testCompoundAssignment()
  ```
- **预期结果**: 复合赋值运算符正确执行

### 6.4 位运算复合赋值
- **测试场景**: 测试位运算复合赋值运算符
- **测试用例**:
  ```typescript
  function testBitwiseCompoundAssignment(): void {
    let x: number = 10

    x <<= 1   // x = x << 1 = 20
    console.log("x after <<= = " + x)

    x >>= 1   // x = x >> 1 = 10
    console.log("x after >>= = " + x)

    x >>>= 1  // x = x >>> 1 = 5
    console.log("x after >>>= = " + x)

    x &= 3    // x = x & 3 = 1
    console.log("x after &= = " + x)

    x ^= 2    // x = x ^ 2 = 3
    console.log("x after ^= = " + x)

    x |= 4    // x = x | 4 = 7
    console.log("x after |= = " + x)
  }

  testBitwiseCompoundAssignment()
  ```
- **预期结果**: 位运算复合赋值运算符正确执行

---

## 7. 展开表达式(Spread Expression)测试

### 7.1 数组展开
- **测试场景**: 测试数组展开表达式
- **测试用例**:
  ```typescript
  function testArraySpread(): void {
    let arr1: number[] = [1, 2, 3]
    let arr2: number[] = [...arr1, 4, 5]  // [1, 2, 3, 4, 5]

    console.log("arr2[0] = " + arr2[0])
    console.log("arr2[1] = " + arr2[1])
    console.log("arr2[2] = " + arr2[2])
    console.log("arr2[3] = " + arr2[3])
    console.log("arr2[4] = " + arr2[4])
  }

  testArraySpread()
  ```
- **预期结果**: 数组展开正确执行

### 7.2 多数组展开
- **测试场景**: 测试多数组展开
- **测试用例**:
  ```typescript
  function testMultipleArraySpread(): void {
    let arr1: number[] = [1, 2]
    let arr2: number[] = [3, 4]
    let arr3: number[] = [...arr1, ...arr2]  // [1, 2, 3, 4]

    console.log("arr3 length = " + arr3.length)
    console.log("arr3[0] = " + arr3[0])
    console.log("arr3[1] = " + arr3[1])
    console.log("arr3[2] = " + arr3[2])
    console.log("arr3[3] = " + arr3[3])
  }

  testMultipleArraySpread()
  ```
- **预期结果**: 多数组展开正确执行

### 7.3 函数调用展开
- **测试场景**: 测试函数调用展开表达式
- **测试用例**:
  ```typescript
  function sum(...numbers: number[]): number {
    let total: number = 0
    for (let i: number = 0; i < numbers.length; i++) {
      total += numbers[i]
    }
    return total
  }

  function testFunctionCallSpread(): void {
    let nums: number[] = [1, 2, 3]
    let result: number = sum(...nums)  // 6

    console.log("result = " + result)
  }

  testFunctionCallSpread()
  ```
- **预期结果**: 函数调用展开正确执行

---

## 8. 可选链(Optional Chaining)测试

### 8.1 基本可选链
- **测试场景**: 测试基本可选链表达式
- **测试用例**:
  ```typescript
  interface User {
    name?: string
  }

  function testBasicOptionalChaining(): void {
    let user: User | null = null
    let name: string | undefined = user?.name  // undefined

    console.log("name is undefined: " + (name === undefined))

    user = { name: "Alice" }
    name = user?.name  // "Alice"
    console.log("name = " + name)
  }

  testBasicOptionalChaining()
  ```
- **预期结果**: 可选链正确处理null/undefined

### 8.2 嵌套可选链
- **测试场景**: 测试嵌套可选链
- **测试用例**:
  ```typescript
  interface Address {
    city?: string
  }

  interface User {
    address?: Address
  }

  function testNestedOptionalChaining(): void {
    let user: User | null = null
    let city: string | undefined = user?.address?.city  // undefined

    console.log("city is undefined: " + (city === undefined))

    user = { address: { city: "Beijing" } }
    city = user?.address?.city  // "Beijing"
    console.log("city = " + city)
  }

  testNestedOptionalChaining()
  ```
- **预期结果**: 嵌套可选链正确执行

### 8.3 可选调用
- **测试场景**: 测试可选调用表达式
- **测试用例**:
  ```typescript
  function testOptionalCall(): void {
    let func: (() => string) | null = null
    let result: string | undefined = func?.()  // undefined

    console.log("result is undefined: " + (result === undefined))

    func = (): string => { return "hello" }
    result = func?.()  // "hello"
    console.log("result = " + result)
  }

  testOptionalCall()
  ```
- **预期结果**: 可选调用正确执行

---

## 9. 空值合并(Nullish Coalescing)测试

### 9.1 基本空值合并
- **测试场景**: 测试基本空值合并运算符
- **测试用例**:
  ```typescript
  function testBasicNullishCoalescing(): void {
    let value: string | null = null
    let result: string = value ?? "default"  // "default"

    console.log("result = " + result)
  }

  testBasicNullishCoalescing()
  ```
- **预期结果**: 空值合并正确执行

### 9.2 非空值不合并
- **测试场景**: 测试非空值不触发合并
- **测试用例**:
  ```typescript
  function testNonNullishCoalescing(): void {
    let value: string | null = "hello"
    let result: string = value ?? "default"  // "hello"

    console.log("result = " + result)
  }

  testNonNullishCoalescing()
  ```
- **预期结果**: 非空值不触发合并

### 9.3 链式空值合并
- **测试场景**: 测试链式空值合并
- **测试用例**:
  ```typescript
  function testChainedNullishCoalescing(): void {
    let a: string | null = null
    let b: string | null = null
    let result: string = a ?? b ?? "default"  // "default"

    console.log("result = " + result)

    b = "value"
    result = a ?? b ?? "default"  // "value"
    console.log("result = " + result)
  }

  testChainedNullishCoalescing()
  ```
- **预期结果**: 链式空值合并正确执行

### 9.4 与假值区分
- **测试场景**: 验证空值合并只对null/undefined生效
- **测试用例**:
  ```typescript
  function testNullishCoalescingWithFalsy(): void {
    let emptyStr: string = ""
    let zero: number = 0
    let bool: boolean = false

    let r1: string = emptyStr ?? "default"  // ""
    let r2: number = zero ?? 1  // 0
    let r3: boolean = bool ?? true  // false

    console.log("r1 = '" + r1 + "'")
    console.log("r2 = " + r2)
    console.log("r3 = " + r3)
  }

  testNullishCoalescingWithFalsy()
  ```
- **预期结果**: 假值不触发合并

---

## 10. 函数调用表达式(Function Call Expression)测试

### 10.1 基本函数调用
- **测试场景**: 测试基本函数调用表达式
- **测试用例**:
  ```typescript
  function greet(name: string): string {
    return "Hello, " + name
  }

  function testBasicFunctionCall(): void {
    let result: string = greet("Alice")  // "Hello, Alice"

    console.log("result = " + result)
  }

  testBasicFunctionCall()
  ```
- **预期结果**: 函数调用正确执行

### 10.2 多参数函数调用
- **测试场景**: 测试多参数函数调用
- **测试用例**:
  ```typescript
  function add(a: number, b: number, c: number): number {
    return a + b + c
  }

  function testMultiParamFunctionCall(): void {
    let result: number = add(1, 2, 3)  // 6

    console.log("result = " + result)
  }

  testMultiParamFunctionCall()
  ```
- **预期结果**: 多参数函数调用正确执行

### 10.3 默认参数函数调用
- **测试场景**: 测试默认参数函数调用
- **测试用例**:
  ```typescript
  function greetWithDefault(name: string, greeting: string = "Hello"): string {
    return greeting + ", " + name
  }

  function testDefaultParamFunctionCall(): void {
    let r1: string = greetWithDefault("Alice")  // "Hello, Alice"
    let r2: string = greetWithDefault("Bob", "Hi")  // "Hi, Bob"

    console.log("r1 = " + r1)
    console.log("r2 = " + r2)
  }

  testDefaultParamFunctionCall()
  ```
- **预期结果**: 默认参数函数调用正确执行

---

## 11. 方法调用表达式(Method Call Expression)测试

### 11.1 实例方法调用
- **测试场景**: 测试实例方法调用表达式
- **测试用例**:
  ```typescript
  class Calculator {
    public add(a: number, b: number): number {
      return a + b
    }
  }

  function testInstanceMethodCall(): void {
    let calc: Calculator = new Calculator()
    let result: number = calc.add(5, 3)  // 8

    console.log("result = " + result)
  }

  testInstanceMethodCall()
  ```
- **预期结果**: 实例方法调用正确执行

### 11.2 静态方法调用
- **测试场景**: 测试静态方法调用表达式
- **测试用例**:
  ```typescript
  class MathUtil {
    public static add(a: number, b: number): number {
      return a + b
    }
  }

  function testStaticMethodCall(): void {
    let result: number = MathUtil.add(5, 3)  // 8

    console.log("result = " + result)
  }

  testStaticMethodCall()
  ```
- **预期结果**: 静态方法调用正确执行

### 11.3 链式方法调用
- **测试场景**: 测试链式方法调用
- **测试用例**:
  ```typescript
  class Builder {
    private value: string = ""

    public add(s: string): Builder {
      this.value += s
      return this
    }

    public build(): string {
      return this.value
    }
  }

  function testChainedMethodCall(): void {
    let result: string = new Builder().add("a").add("b").build()  // "ab"

    console.log("result = " + result)
  }

  testChainedMethodCall()
  ```
- **预期结果**: 链式方法调用正确执行

---

## 12. Lambda表达式(Lambda Expressions)测试

### 12.1 基本Lambda表达式
- **测试场景**: 测试基本Lambda表达式
- **测试用例**:
  ```typescript
  function testBasicLambda(): void {
    let add = (a: number, b: number): number => a + b
    let result: number = add(5, 3)  // 8

    console.log("result = " + result)
  }

  testBasicLambda()
  ```
- **预期结果**: Lambda表达式正确执行

### 12.2 单参数Lambda表达式
- **测试场景**: 测试单参数Lambda表达式
- **测试用例**:
  ```typescript
  function testSingleParamLambda(): void {
    let square = (x: number): number => x * x
    let result: number = square(5)  // 25

    console.log("result = " + result)
  }

  testSingleParamLambda()
  ```
- **预期结果**: 单参数Lambda表达式正确执行

### 12.3 无参数Lambda表达式
- **测试场景**: 测试无参数Lambda表达式
- **测试用例**:
  ```typescript
  function testNoParamLambda(): void {
    let getRandom = (): number => Math.random()
    let result: number = getRandom()

    console.log("result = " + result)
  }

  testNoParamLambda()
  ```
- **预期结果**: 无参数Lambda表达式正确执行

### 12.4 块体Lambda表达式
- **测试场景**: 测试块体Lambda表达式
- **测试用例**:
  ```typescript
  function testBlockBodyLambda(): void {
    let complex = (x: number): number => {
      let result: number = x * 2
      return result + 1
    }
    let result: number = complex(5)  // 11

    console.log("result = " + result)
  }

  testBlockBodyLambda()
  ```
- **预期结果**: 块体Lambda表达式正确执行

---

## 13. instanceof表达式测试

### 13.1 基本instanceof检查
- **测试场景**: 测试基本instanceof表达式
- **测试用例**:
  ```typescript
  class Animal {}
  class Dog extends Animal {}

  function testBasicInstanceof(): void {
    let pet: Animal = new Dog()
    let isDog: boolean = pet instanceof Dog  // true

    console.log("isDog = " + isDog)
  }

  testBasicInstanceof()
  ```
- **预期结果**: instanceof正确判断类型

### 13.2 继承链instanceof检查
- **测试场景**: 测试继承链instanceof检查
- **测试用例**:
  ```typescript
  class Animal {}
  class Dog extends Animal {}

  function testInheritanceChainInstanceof(): void {
    let pet: Dog = new Dog()
    let isAnimal: boolean = pet instanceof Animal  // true
    let isDog: boolean = pet instanceof Dog  // true
    let isObject: boolean = pet instanceof Object  // true

    console.log("isAnimal = " + isAnimal)
    console.log("isDog = " + isDog)
    console.log("isObject = " + isObject)
  }

  testInheritanceChainInstanceof()
  ```
- **预期结果**: 继承链instanceof检查正确

### 13.3 null/undefined instanceof检查
- **测试场景**: 测试null/undefined的instanceof检查
- **测试用例**:
  ```typescript
  class Animal {}

  function testNullUndefinedInstanceof(): void {
    let isNull: boolean = null instanceof Animal  // false
    let isUndef: boolean = undefined instanceof Animal  // false

    console.log("isNull = " + isNull)
    console.log("isUndef = " + isUndef)
  }

  testNullUndefinedInstanceof()
  ```
- **预期结果**: null/undefined instanceof返回false

---

## 14. as表达式测试

### 14.1 类型断言
- **测试场景**: 测试as类型断言表达式
- **测试用例**:
  ```typescript
  function testTypeAssertion(): void {
    let value: string = "hello"
    let str: string = value as string

    console.log("str = " + str)
  }

  testTypeAssertion()
  ```
- **预期结果**: 类型断言正确执行

### 14.2 非空断言
- **测试场景**: 测试非空断言表达式
- **测试用例**:
  ```typescript
  function testNonNullAssertion(): void {
    let nullable: string | null = "value"
    let nonNull: string = nullable!  // 断言不为null

    console.log("nonNull = " + nonNull)
  }

  testNonNullAssertion()
  ```
- **预期结果**: 非空断言正确执行

---

## 15. 综合测试场景

### 15.1 复杂表达式组合
- **测试场景**: 测试复杂表达式组合
- **测试用例**:
  ```typescript
  function testComplexExpressionCombination(): void {
    let a: number = 5
    let b: number = 10
    let c: number = 3
    let result: number = (a + b) * c / 2 - 1  // (15 * 3) / 2 - 1 = 45 / 2 - 1 = 22 - 1 = 21

    console.log("result = " + result)
  }

  testComplexExpressionCombination()
  ```
- **预期结果**: 复杂表达式组合正确计算

### 15.2 运算符混合使用
- **测试场景**: 测试多种运算符混合使用
- **测试用例**:
  ```typescript
  function testMixedOperators(): void {
    let x: number = 10
    let y: number = 5
    let result: boolean = (x > y) && (x % y === 0)  // true && true = true

    console.log("result = " + result)
  }

  testMixedOperators()
  ```
- **预期结果**: 运算符混合使用正确执行

### 15.3 嵌套表达式
- **测试场景**: 测试嵌套表达式
- **测试用例**:
  ```typescript
  function testNestedExpressions(): void {
    let x: number = 5
    let result: number = x * (x + (x - 1))  // 5 * (5 + 4) = 45

    console.log("result = " + result)
  }

  testNestedExpressions()
  ```
- **预期结果**: 嵌套表达式正确计算

### 15.4 长表达式链
- **测试场景**: 测试长表达式链
- **测试用例**:
  ```typescript
  function testLongExpressionChain(): void {
    let result: number = 1 + 2 + 3 + 4 + 5 + 6 + 7 + 8 + 9 + 10  // 55

    console.log("result = " + result)
  }

  testLongExpressionChain()
  ```
- **预期结果**: 长表达式链正确计算

---

## 测试优先级

### P0 - 核心功能（必须测试）
- 主要表达式（字面量、this、super、标识符）
- 一元表达式（递增递减、算术、逻辑、typeof）
- 二元表达式（算术、比较、相等性、逻辑、位运算）
- 条件表达式
- 赋值表达式

### P1 - 重要功能（应该测试）
- 运算符优先级和结合性
- 展开表达式
- 可选链
- 空值合并
- 函数/方法调用表达式
- Lambda表达式

### P2 - 边界情况（可以测试）
- instanceof表达式
- as表达式
- 综合测试场景
- 边界值测试
- 性能测试

---

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| 主要表达式 | 100% |
| 一元表达式 | 100% |
| 二元表达式 | 100% |
| 条件表达式 | 100% |
| 赋值表达式 | 100% |
| 展开表达式 | 100% |
| 可选链 | 100% |
| 空值合并 | 100% |
| 函数/方法调用 | 100% |
| Lambda表达式 | 100% |
| instanceof/as | 90%+ |
| 运算符优先级 | 100% |
| 边界情况 | 80%+ |

---

## 注意事项

1. **⚠️ 文档未明确说明的内容**：
   - yield 表达式的具体行为
   - void 运算符的具体行为
   - await 表达式的具体行为
   - in 运算符的具体行为

2. **测试原则**：
   - 严格遵循 ArkTS 静态类型规范
   - 不假设 TypeScript 特性
   - 所有测试用例必须可编译（除非测试错误场景）
   - ArkTS 整数除法是整数除法，不是浮点除法

3. **测试工具**：
   - 使用 ArkTS 编译器进行编译测试
   - 使用运行时测试验证行为
   - 使用类型检查工具验证类型安全
