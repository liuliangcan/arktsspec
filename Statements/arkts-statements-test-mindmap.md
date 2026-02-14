# ArkTS Statements 测试设计脑图

## 1. if-else 语句测试

### 1.1 基本 if 语句
- **测试场景**: 测试基本 if 条件语句
- **测试用例**:
  ```typescript
  function testBasicIf(): void {
    let x: number = 10

    if (x > 5) {
      console.log("x is greater than 5")
    }

    if (x < 5) {
      console.log("x is less than 5")
    }
  }

  testBasicIf()
  ```
- **预期结果**: 输出 "x is greater than 5"

### 1.2 if-else 语句
- **测试场景**: 测试 if-else 条件语句
- **测试用例**:
  ```typescript
  function testIfElse(): void {
    let x: number = 10

    if (x > 5) {
      console.log("x is greater than 5")
    } else {
      console.log("x is not greater than 5")
    }

    let y: number = 3
    if (y > 5) {
      console.log("y is greater than 5")
    } else {
      console.log("y is not greater than 5")
    }
  }

  testIfElse()
  ```
- **预期结果**: 输出 "x is greater than 5" 和 "y is not greater than 5"

### 1.3 if-else if-else 语句
- **测试场景**: 测试多分支 if-else if-else 语句
- **测试用例**:
  ```typescript
  function testIfElseIfElse(): void {
    let x: number = 10

    if (x > 10) {
      console.log("x is greater than 10")
    } else if (x === 10) {
      console.log("x equals 10")
    } else {
      console.log("x is less than 10")
    }

    let y: number = 5
    if (y > 10) {
      console.log("y is greater than 10")
    } else if (y === 10) {
      console.log("y equals 10")
    } else {
      console.log("y is less than 10")
    }
  }

  testIfElseIfElse()
  ```
- **预期结果**: 输出 "x equals 10" 和 "y is less than 10"

### 1.4 嵌套 if 语句
- **测试场景**: 测试嵌套 if 语句
- **测试用例**:
  ```typescript
  function testNestedIf(): void {
    let x: number = 10
    let y: number = 5

    if (x > 5) {
      if (y > 3) {
        console.log("x > 5 and y > 3")
      } else {
        console.log("x > 5 but y <= 3")
      }
    } else {
      console.log("x <= 5")
    }
  }

  testNestedIf()
  ```
- **预期结果**: 输出 "x > 5 and y > 3"

### 1.5 if 语句与复杂条件
- **测试场景**: 测试 if 语句与复杂布尔表达式
- **测试用例**:
  ```typescript
  function testIfWithComplexCondition(): void {
    let x: number = 10
    let y: number = 5
    let z: number = 3

    if (x > y && y > z) {
      console.log("x > y > z")
    }

    if (x > y || z > y) {
      console.log("x > y or z > y")
    }

    if (!(x < y)) {
      console.log("x is not less than y")
    }
  }

  testIfWithComplexCondition()
  ```
- **预期结果**: 输出 "x > y > z"、"x > y or z > y"、"x is not less than y"

---

## 2. while 和 do-while 语句测试

### 2.1 while 循环
- **测试场景**: 测试基本 while 循环
- **测试用例**:
  ```typescript
  function testWhileLoop(): void {
    let i: number = 0
    let sum: number = 0

    while (i < 5) {
      sum += i
      i++
    }

    console.log("sum = " + sum)  // 0 + 1 + 2 + 3 + 4 = 10
  }

  testWhileLoop()
  ```
- **预期结果**: 输出 "sum = 10"

### 2.2 do-while 循环
- **测试场景**: 测试 do-while 循环
- **测试用例**:
  ```typescript
  function testDoWhileLoop(): void {
    let i: number = 0
    let sum: number = 0

    do {
      sum += i
      i++
    } while (i < 5)

    console.log("sum = " + sum)  // 10
  }

  testDoWhileLoop()
  ```
- **预期结果**: 输出 "sum = 10"

### 2.3 while 循环与 break
- **测试场景**: 测试 while 循环中的 break 语句
- **测试用例**:
  ```typescript
  function testWhileWithBreak(): void {
    let i: number = 0

    while (i < 10) {
      if (i === 5) {
        break
      }
      console.log("i = " + i)
      i++
    }
  }

  testWhileWithBreak()
  ```
- **预期结果**: 输出 i = 0 到 i = 4

### 2.4 while 循环与 continue
- **测试场景**: 测试 while 循环中的 continue 语句
- **测试用例**:
  ```typescript
  function testWhileWithContinue(): void {
    let i: number = 0

    while (i < 5) {
      i++
      if (i % 2 === 0) {
        continue
      }
      console.log("i = " + i)  // 只输出奇数
    }
  }

  testWhileWithContinue()
  ```
- **预期结果**: 输出 i = 1, i = 3, i = 5

### 2.5 do-while 至少执行一次
- **测试场景**: 验证 do-while 至少执行一次
- **测试用例**:
  ```typescript
  function testDoWhileAtLeastOnce(): void {
    let i: number = 10
    let count: number = 0

    do {
      count++
    } while (i < 5)

    console.log("count = " + count)  // 1
  }

  testDoWhileAtLeastOnceOnce()
  ```
- **预期结果**: 输出 "count = 1"

---

## 3. for 语句测试

### 3.1 标准 for 循环
- **测试场景**: 测试标准 for 循环
- **测试用例**:
  ```typescript
  function testStandardForLoop(): void {
    let sum: number = 0

    for (let i: number = 0; i < 5; i++) {
      sum += i
    }

    console.log("sum = " + sum)  // 10
  }

  testStandardForLoop()
  ```
- **预期结果**: 输出 "sum = 10"

### 3.2 使用已存在变量的 for 循环
- **测试场景**: 测试使用已存在变量的 for 循环
- **测试用例**:
  ```typescript
  function testForWithExistingVariable(): void {
    let k: number

    for (k = 1; k < 5; k++) {
      console.log("k = " + k)
    }

    console.log("final k = " + k)  // 5
  }

  testForWithExistingVariable()
  ```
- **预期结果**: 输出 k = 1 到 k = 4，然后输出 final k = 5

### 3.3 多初始化器和更新器
- **测试场景**: 测试多初始化器和更新器的 for 循环
- **测试用例**:
  ```typescript
  function testForWithMultipleInitUpdate(): void {
    for (let i: number = 0, j: number = 10; i < j; i++, j--) {
      console.log("i = " + i + ", j = " + j)
    }
  }

  testForWithMultipleInitUpdate()
  ```
- **预期结果**: 输出 i 和 j 的值，i 递增，j 递减

### 3.4 for 循环与 break
- **测试场景**: 测试 for 循环中的 break 语句
- **测试用例**:
  ```typescript
  function testForWithBreak(): void {
    for (let i: number = 0; i < 10; i++) {
      if (i === 5) {
        break
      }
      console.log("i = " + i)
    }
  }

  testForWithBreak()
  ```
- **预期结果**: 输出 i = 0 到 i = 4

### 3.5 for 循环与 continue
- **测试场景**: 测试 for 循环中的 continue 语句
- **测试用例**:
  ```typescript
  function testForWithContinue(): void {
    for (let i: number = 0; i < 5; i++) {
      if (i % 2 === 0) {
        continue
      }
      console.log("i = " + i)  // 只输出奇数
    }
  }

  testForWithContinue()
  ```
- **预期结果**: 输出 i = 1, i = 3

### 3.6 嵌套 for 循环
- **测试场景**: 测试嵌套 for 循环
- **测试用例**:
  ```typescript
  function testNestedForLoop(): void {
    for (let i: number = 0; i < 3; i++) {
      for (let j: number = 0; j < 3; j++) {
        console.log("i = " + i + ", j = " + j)
      }
    }
  }

  testNestedForLoop()
  ```
- **预期结果**: 输出所有 i 和 j 的组合

---

## 4. for-of 语句测试

### 4.1 数组迭代
- **测试场景**: 测试 for-of 数组迭代
- **测试用例**:
  ```typescript
  function testForOfArray(): void {
    let numbers: number[] = [1, 2, 3, 4, 5]
    let sum: number = 0

    for (const num of numbers) {
      sum += num
    }

    console.log("sum = " + sum)  // 15
  }

  testForOfArray()
  ```
- **预期结果**: 输出 "sum = 15"

### 4.2 字符串迭代
- **测试场景**: 测试 for-of 字符串迭代
- **测试用例**:
  ```typescript
  function testForOfString(): void {
    let str: string = "hello"
    let result: string = ""

    for (const ch of str) {
      result += ch + " "
    }

    console.log("result = " + result)  // "h e l l o "
  }

  testForOfString()
  ```
- **预期结果**: 输出 "result = h e l l o "

### 4.3 带显式类型的 for-of
- **测试场景**: 测试带显式类型的 for-of
- **测试用例**:
  ```typescript
  function testForOfWithExplicitType(): void {
    for (let num: number of [1, 2, 3]) {
      console.log("num = " + num)
    }
  }

  testForOfWithExplicitType()
  ```
- **预期结果**: 输出 num = 1, 2, 3

### 4.4 for-of 与 break
- **测试场景**: 测试 for-of 中的 break 语句
- **测试用例**:
  ```typescript
  function testForOfWithBreak(): void {
    let numbers: number[] = [1, 2, 3, 4, 5]

    for (const num of numbers) {
      if (num === 3) {
        break
      }
      console.log("num = " + num)
    }
  }

  testForOfWithBreak()
  ```
- **预期结果**: 输出 num = 1, 2

### 4.5 for-of 与 continue
- **测试场景**: 测试 for-of 中的 continue 语句
- **测试用例**:
  ```typescript
  function testForOfWithContinue(): void {
    let numbers: number[] = [1, 2, 3, 4, 5]

    for (const num of numbers) {
      if (num % 2 === 0) {
        continue
      }
      console.log("num = " + num)  // 只输出奇数
    }
  }

  testForOfWithContinue()
  ```
- **预期结果**: 输出 num = 1, 3, 5

---

## 5. break 语句测试

### 5.1 无标签 break
- **测试场景**:测试无标签 break 退出最内层循环
- **测试用例**:
  ```typescript
  function testBreakWithoutLabel(): void {
    let count: number = 0

    while (true) {
      count++
      if (count === 5) {
        break
      }
    }

    console.log("count = " + count)  // 5
  }

  testBreakWithoutLabel()
  ```
- **预期结果**: 输出 "count = 5"

### 5.2 带标签 break
- **测试场景**: 测试带标签 break 退出外层循环
- **测试用例**:
  ```typescript
  function testBreakWithLabel(): void {
    outer: for (let i: number = 0; i < 3; i++) {
      for (let j: number = 0; j < 3; j++) {
        if (i === 1 && j === 1) {
          break outer
        }
        console.log("i = " + i + ", j = " + j)
      }
    }
  }

  testBreakWithLabel()
  ```
- **预期结果**: 输出 (0,0), (0,1), (0,2), (1,0) 后退出

### 5.3 break 在 switch 中
- **测试场景**: 测试 break 在 switch 语句中
- **测试用例**:
  ```typescript
  function testBreakInSwitch(): void {
    let value: number = 2

    switch (value) {
      case 1:
        console.log("one")
        break
      case 2:
        console.log("two")
        break
      case 3:
        console.log("three")
        break
      default:
        console.log("other")
    }
  }

  testBreakInSwitch()
  ```
- **预期结果**: 输出 "two"

---

## 6. continue 语句测试

### 6.1 无标签 continue
- **测试场景**: 测试无标签 continue 跳过当前迭代
- **测试用例**:
  ```typescript
  function testContinueWithoutLabel(): void {
    for (let i: number = 0; i < 5; i++) {
      if (i % 2 === 0) {
        continue
      }
      console.log("i = " + i)  // 只输出奇数
    }
  }

  testContinueWithoutLabel()
  ```
- **预期结果**: 输出 i = 1, 3

### 6.2 带标签 continue
- **测试场景**: 测试带标签 continue 继续外层循环
- **测试用例**:
  ```typescript
  function testContinueWithLabel(): void {
    outer: for (let i: number = 0; i < 3; i++) {
      for (let j: number = 0; j < 3; j++) {
        if (j === 1) {
          continue outer
        }
        console.log("i = " + i + ", j = " + j)
      }
    }
  }

  testContinueWithLabel()
  ```
- **预期结果**: 输出 (0,0), (1,0), (2,0)

### 6.3 continue 在 while 循环中
- **测试场景**: 测试 continue 在 while 循环中
- **测试用例**:
  ```typescript
  function testContinueInWhile(): void {
    let i: number = 0

    while (i < 5) {
      i++
      if (i % 2 === 0) {
        continue
      }
      console.log("i = " + i)  // 只输出奇数
    }
  }

  testContinueInWhile()
  ```
- ****预期结果**: 输出 i = 1, 3, 5

---

## 7. return 语句测试

### 7.1 带返回值的 return
- **测试场景**: 测试带返回值的 return 语句
- **测试用例**:
  ```typescript
  function add(a: number, b: number): number {
    return a + b
  }

  function testReturnWithValue(): void {
    let result: number = add(5, 3)
    console.log("result = " + result)  // 8
  }

  testReturnWithValue()
  ```
- **预期结果**: 输出 "result = 8"

### 7.2 不带返回值的 return (void 函数)
- **测试场景**: 测试不带返回值的 return 语句
- **测试用例**:
  ```typescript
  function log(message: string): void {
    console.log(message)
    return
  }

  function testReturnWithoutValue(): void {
    log("Hello")
  }

  testReturnWithoutValue()
  ```
- **预期结果**: 输出 "Hello"

### 7.3 return 在条件语句中
- **测试场景**: 测试 return 在条件语句中提前返回
- **测试用例**:
  ```typescript
  function getSign(x: number): string {
    if (x > 0) {
      return "positive"
    } else if (x < 0) {
      return "negative"
    } else {
      return "zero"
    }
  }

  function testReturnInCondition(): void {
    console.log("getSign(5) = " + getSign(5))      // positive
    console.log("getSign(-5) = " + getSign(-5))    // negative
    console.log("getSign(0) = " + getSign(0))      // zero
  }

  testReturnInCondition()
  ```
- **预期结果**: 输出 "positive"、"negative"、"zero"

### 7.4 return 在循环中
- **测试场景**: 测试 return 在循环中提前返回
- **测试用例**:
  ```typescript
  function findFirst(numbers: number[], target: number): number {
    for (let i: number = 0; i < numbers.length; i++) {
      if (numbers[i] === target) {
        return i
      }
    }
    return -1
  }

  function testReturnInLoop(): void {
    let arr: number[] = [1, 2, 3, 4, 5]
    let index: number = findFirst(arr, 3)
    console.log("index = " + index)  // 2
  }

  testReturnInLoop()
  ```
- **预期结果**: 输出 "index = 2"

---

## 8. switch 语句测试

### 8.1 基本 switch 语句
- **测试场景**: 测试基本 switch 语句
- **测试用例**:
  ```typescript
  function testBasicSwitch(): void {
    let value: string = "B"

    switch (value) {
      case "A":
        console.log("A")
        break
      case "B":
        console.log("B")
        break
      case "C":
        console.log("C")
        break
      default:
        console.log("Other")
    }
  }

  testBasicSwitch()
  ```
- **预期结果**: 输出 "B"

### 8.2 switch 与 fallthrough
- **测试场景**: 测试 switch 的 fallthrough 行为
- **测试用例**:
  ```typescript
  function testSwitchFallthrough(): void {
    let value: string = "A"

    switch (value) {
      case "A":
        console.log("A")
        // 没有 break，fallthrough
      case "B":
        console.log("B")
        break
      default:
        console.log("Other")
    }
  }

  testSwitchFallthrough()
  ```
- **预期结果**: 输出 "A" 和 "B"

### 8.3 switch 与 default
- **测试场景**: 测试 switch 的 default 分支
- **测试用例**:
  ```typescript
  function testSwitchDefault(): void {
    let value: string = "D"

    switch (value) {
      case "A":
        console.log("A")
        break
      case "B":
        console.log("B")
        break
      case "C":
        console.log("C")
        break
      default:
        console.log("Other")
    }
  }

  testSwitchDefault()
  ```
- **预期结果**: 输出 "Other"

### 8.4 switch 与数字
- **测试场景**: 测试 switch 与数字类型
- **测试用例**:
  ```typescript
  function testSwitchWithNumbers(): void {
    let value: number = 2

    switch (value) {
      case 1:
        console.log("one")
        break
      case 2:
        console.log("two")
        break
      case 3:
        console.log("three")
        break
      default:
        console.log("other")
    }
  }

  testSwitchWithNumbers()
  ```
- **预期结果**: 输出 "two"

### 8.5 嵌套 switch
- **测试场景**: 测试嵌套 switch 语句
- **测试用例**:
  ```typescript
  function testNestedSwitch(): void {
    let x: number = 1
    let y: number = 2

    switch (x) {
      case 1:
        switch (y) {
          case 1:
            console.log("1, 1")
            break
          case 2:
            console.log("1, 2")
            break
        }
        break
      case 2:
        console.log("2")
        break
    }
  }

  testNestedSwitch()
  ```
- **预期结果**: 输出 "1, 2"

---

## 9. throw 语句测试

### 9.1 抛出 Error 对象
- **测试场景**: 测试抛出标准 Error 对象
- **_测试用例**:
  ```typescript
  function divide(a: number, b: number): number {
    if (b === 0) {
      throw new Error("Division by zero")
    }
    return a / b
  }

  function testThrowError(): void {
    try {
      let result: number = divide(10, 0)
    } catch (e: Error) {
      console.log("Error: " + e.message)
    }
  }

  testThrowError()
  ```
- **预期结果**: 输出 "Error: Division by zero"

### 9.2 抛出自定义错误
- **测试场景**: 测试抛出自定义错误类
- **测试用例**:
  ```typescript
  class CustomError extends Error {
    constructor(message: string) {
      super(message)
    }
  }

  function validateAge(age: number): void {
    if (age < 0) {
      throw new CustomError("Age cannot be negative")
    }
  }

  function testThrowCustomError(): void {
    try {
      validateAge(-5)
    } catch (e: Error) {
      console.log("CustomError: " + e.message)
    }
  }

  testThrowCustomError()
  ```
- **预期结果**: 输出 "CustomError: Age cannot be negative"

### 9.3 throw 在条件中
- **测试场景**: 测试 throw 在条件语句中
- **测试用例**:
  ```typescript
  function processValue(value: number): string {
    if (value < 0) {
      throw new Error("Value cannot be negative")
    } else if (value > 100) {
      throw new Error("Value cannot exceed 100")
    }
    return "Value is valid"
  }

  function testThrowInCondition(): void {
    try {
      processValue(150)
    } catch (e: Error) {
      console.log("Error: " + e.message)
    }
  }

  testThrowInCondition()
  ```
- **预期结果**: 输出 "Error: Value cannot exceed 100"

---

## 10. try-catch-finally 语句测试

### 10.1 try-catch 语句
- **测试场景**: 测试基本 try-catch 语句
- **测试用例**:
  ```typescript
  function testTryCatch(): void {
    try {
      let x: number = 10
      let y: number = 0
      let result: number = x / y
    } catch (e: Error) {
      console.log("Caught error: " + e.message)
    }
  }

  testTryCatch()
  ```
- **预期结果**: 输出错误信息

### 10.2 try-finally 语句
- **测试场景**: 测试 try-finally 语句
- **测试用例**:
  ```typescript
  function testTryFinally(): void {
    let resource: string = "opened"

    try {
      console.log("Using resource: " + resource)
    } finally {
      console.log("Cleaning up resource")
    }
  }

  testTryFinally()
  ```
- **预期结果**: 输出 "Using resource: opened" 和 "Cleaning up resource"

### 10.3 try-catch-finally 语句
- **测试场景**: 测试完整的 try-catch-finally 语句
- **测试用例**:
  ```typescript
  function testTryCatchFinally(): void {
    let executed: string = ""

    try {
      executed += "try "
      throw new Error("Test error")
    } catch (e: Error) {
      executed += "catch "
    } finally {
      executed += "finally "
    }

    console.log("executed: " + executed)  // "try catch finally "
  }

  testTryCatchFinally()
  ```
- **预期结果**: 输出 "executed: try catch finally "

### 10.4 无错误时的执行流程
- **测试场景**: 测试无错误时 try-finally 的执行流程
- **测试用例**:
  ```typescript
  function testTryFinallyNoError(): void {
    let executed: string = ""

    try {
      executed += "try "
    } catch (e: Error) {
      executed += "catch "
    } finally {
      executed += "finally "
    }

    console.log("executed: " + executed)  // "try finally "
  }

  testTryFinallyNoError()
  ```
- **预期结果**: 输出 "executed: try finally "

### 10.5 嵌套 try-catch
- **测试场景**: 测试嵌套 try-catch 语句
- **测试用例**:
  ```typescript
  function testNestedTryCatch(): void {
    try {
      try {
        throw new Error("Inner error")
      } catch (e: Error) {
        console.log("Inner catch: " + e.message)
        throw new Error("Outer error")
      }
    } catch (e: Error) {
      console.log("Outer catch: " + e.message)
    }
  }

  testNestedTryCatch()
  ```
- **预期结果**: 输出 "Inner catch: Inner error" 和 "Outer catch: Outer error"

---

## 11. Block 语句测试

### 11.1 基本 Block 语句
- **测试场景**: 测试基本 Block 语句
- **测试用例**:
  ```typescript
  function testBasicBlock(): void {
    let x: number = 1

    {
      let y: number = 2
      console.log("x = " + x + ", y = " + y)
    }

    // y 在这里不可访问
    console.log("x = " + x)
  }

  testBasicBlock()
  ```
- **预期结果**: 输出 "x = 1, y = 2" 和 "x = 1"

### 11.2 Block 作用域
- **测试场景**: 测试 Block 语句的作用域
- **测试用例**:
  ```typescript
  function testBlockScope(): void {
    let x: number = 1

    {
      let x: number = 2  // 新的变量，遮蔽外层 x
      console.log("inner x = " + x)
    }

    console.log("outer x = " + x)
  }

  testBlockScope()
  ```
- **预期结果**: 输出 "inner x = 2" 和 "outer x = 1"

### 11.3 嵌套 Block
- **测试场景**: 测试嵌套 Block 语句
- **测试用例**:
  ```typescript
  function testNestedBlock(): void {
    let x: number = 1

    {
      let y: number = 2

      {
        let z: number = 3
        console.log("x = " + x + ", y = " + y + ", z = " + z)
      }

      console.log("x = " + x + ", y = " + y)
    }

    console.log("x = " + x)
  }

  testNestedBlock()
  ```
- **预期结果**: 输出各层级的变量值

---

## 12. Local Declarations 测试

### 12.1 let 声明（可变）
- **测试场景**: 测试 let 声明和重新赋值
- **测试用例**:
  ```typescript
  function testLetDeclaration(): void {
    let x: number = 1
    console.log("x = " + x)  // 1

    x = 2
    console.log("x = " + x)  // 2

    x = x + 3
    console.log("x = " + x)  // 5
  }

  testLetDeclaration()
  ```
- **预期结果**: 输出 x = 1, 2, 5

### 12.2 const 声明（不可变）
- **测试场景**: 测试 const 声明
- **测试用例**:
  ```typescript
  function testConstDeclaration(): void {
    const x: number = 1
    console.log("x = " + x)  // 1

    // x = 2  // ERROR: cannot reassign const
  }

  testConstDeclaration()
  ```
- **预期结果**: 输出 "x = 1"

### 12.3 类型推断
- **测试场景**: 测试变量类型推断
- **测试用例**:
  ```typescript
  function testTypeInference(): void {
    let x = 3.14  // 推断为 number
    let y = "hello"  // 推断为 string
    let z = true  // 推断为 boolean

    console.log("typeof x = " + typeof x)
    console.log("typeof y = " + typeof y)
    console.log("typeof z = " + typeof z)
  }

  testTypeInference()
  ```
- **预期结果**: 输出各变量的类型

### 12.4 作用域中的 let 和 const
- **测试场景**: 测试作用域中的 let 和 const
- **测试用例**:
  ```typescript
  function testLetConstInScope(): void {
    if (true) {
      let x: number = 1
      const y: number = 2
      console.log("x = " + x + ", y = " + y)
    }

    // x 和 y 在这里不可访问
  }

  testLetConstInScope()
  ```
- **预期结果**: 输出 "x = 1, y = 2"

---

## 13. Labeled Statements 测试

### 13.1 基本 Label
- **测试场景**: 测试基本 Label 语句
- **测试用例**:
  ```typescript
  function testBasicLabel(): void {
    myLabel: for (let i: number = 0; i < 3; i++) {
      console.log("i = " + i)
      if (i === 1) {
        break myLabel
      }
    }
  }

  testBasicLabel()
  ```
- **预期结果**: 输出 i = 0, 1

### 13.2 Label 与 break
- **测试场景**: 测试 Label 与 break 配合使用
- **测试用例**:
  ```typescript
  function testLabelWithBreak(): void {
    outer: for (let i: number = 0; i < 3; i++) {
      for (let j: number = 0; j < 3; j++) {
        if (i === 1 && j === 1) {
          break outer
        }
        console.log("i = " + i + ", j = " + j)
      }
    }
  }

  testLabelWithBreak()
  ```
- **预期结果**: 输出 (0,0), (0,1), (0,2), (1,0) 后退出

### 13.3 Label 与 continue
- **测试场景**: 测试 Label 与 continue 配合使用
- **测试用例**:
  ```typescript
  function testLabelWithContinue(): void {
    outer: for (let i: number = 0; i < 3; i++) {
      for (let j: number = 0; j < 3; j++) {
        if (j === 1) {
          continue outer
        }
        console.log("i = " + i + ", j = " + j)
      }
    }
  }

  testLabelWithContinue()
  ```
- **预期结果**: 输出 (0,0), (1,0), (2,0)

### 13.4 多层 Label
- **测试场景**: 测试多层 Label
- **测试用例**:
  ```typescript
  function testMultipleLabels(): void {
    level1: for (let i: number = 0; i < 2; i++) {
      level2: for (let j: number = 0; j < 2; j++) {
        level3: for (let k: number = 0; k < 2; k++) {
          if (i === 1 && j === 1 && k === 0) {
            break level1
          }
          console.log("i = " + i + ", j = " + j + ", k = " + k)
        }
      }
    }
  }

  testMultipleLabels()
  ```
- **预期结果**: 输出部分组合后退出

---

## 综合测试场景

### 综合1: 复杂控制流
- **测试场景**: 测试多种控制流语句组合
- **测试用例**:
  ```typescript
  function testComplexControlFlow(): void {
    let numbers: number[] = [1, 2, 3, 4, 5]
    let sum: number = 0

    for (const num of numbers) {
      if (num % 2 === 0) {
        continue
      }
      sum += num
    }

    console.log("sum of odds = " + sum)  // 9
  }

  testComplexControlFlow()
  ```
- **预期结果**: 输出 "sum of odds = 9"

### 综合2: 错误处理与控制流
- **测试场景**: 测试错误处理与控制流组合
- **测试用例**:
  ```typescript
  function processItem(item: number): number {
    if (item < 0) {
      throw new Error("Negative value")
    }
    return item * 2
  }

  function testErrorHandlingWithControlFlow(): void {
    let items: number[] = [1, 2, -3, 4, 5]

    for (const item of items) {
      try {
        let result: number = processItem(item)
        console.log("result = " + result)
      } catch (e: Error) {
        console.log("Error: " + e.message)
      }
    }
  }

  testErrorHandlingWithControlFlow()
  ```
- **预期结果**: 输出处理结果和错误信息

---

## 测试优先级

### P0 - 核心功能（必须测试）
- if-else 语句
- while 和 do-while 语句
- for 语句
- for-of 语句
- break 和 continue 语句
- return 语句

### P1 - 重要功能（应该测试）
- switch 语句
- throw 语句
- try-catch-finally 语句
- Block 语句
- Local Declarations (let/const)

### P2 - 边界情况（可以测试）
- Labeled Statements
- 综合测试场景
- 边界值测试
- 嵌套语句测试

---

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| if-else 语句 | 100% |
| while/do-while | 100% |
| for 语句 | 100% |
| for-of 语句 | 100% |
| break/continue | 100% |
| return 语句 | 100% |
| switch 语句 | 100% |
| throw 语句 | 90%+ |
| try-catch-finally | 100% |
| Block 语句 | 100% |
| Local Declarations | 100% |
| Labeled Statements | 80%+ |
| 综合测试场景 | 80%+ |

---

## 注意事项

1. **⚠️ 文档未明确说明的内容**：
   - for-in 语句的行为（文档中未提及）
   - 标签语句的更多细节
   - 某些边界情况的具体行为

2. **测试原则**：
   - 严格遵循 ArkTS 静态类型规范
   - 不假设 TypeScript 特性
   - 所有测试用例必须可编译（除非测试错误场景）
   - 所有变量必须有明确的类型注解

3. **测试工具**：
   - 使用 ArkTS 编译器进行编译测试
   - 使用运行时测试验证行为
   - 使用类型检查工具验证类型安全
