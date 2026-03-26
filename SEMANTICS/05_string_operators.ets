/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

/**
 * ArkTS Semantics Test - String Operators Context
 * 测试字符串运算符上下文：字符串连接和类型转换
 */

// ============================================
// 顶层类定义（ArkTS 不支持局部类）
// ============================================

// 枚举定义：颜色
enum Color_String {
  Red,
  Green,
  Blue
}

class Point {
  public x: number
  public y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }

  toString(): string {
    return `Point(${this.x}, ${this.y})`
  }
}

// ============================================
// 5.1 字符串连接测试
// ============================================

/**
 * 测试字符串与数字的连接
 * @expect: 非字符串操作数转换为字符串
 */
export function testStringNumberConcatenation(): void {
  let s: string = "hello"
  let n: number = 123

  let result = s + n  // result 的类型为 string，值为 "hello123"
  console.log("String + number:", result)
}

/**
 * 测试字符串与布尔的连接
 * @expect: 布尔值转换为字符串
 */
export function testStringBooleanConcatenation(): void {
  let s: string = "Value: "
  let b: boolean = true

  let result = s + b  // result 的类型为 string，值为 "Value: true"
  console.log("String + boolean:", result)
}

/**
 * 测试字符串与 null 的连接
 * @expect: null 转换为字符串 "null"
 */
export function testStringNullConcatenation(): void {
  let s: string = "Value: "
  let n: null = null

  let result = s + n  // result 的类型为 string，值为 "Value: null"
  console.log("String + null:", result)
}

/**
 * 测试字符串与 undefined 的连接
 * @expect: undefined 转换为字符串 "undefined"
 */
export function testStringUndefinedConcatenation(): void {
  let s: string = "Value: "
  let u: undefined = undefined

  let result = s + u  // result 的类型为 string，值为 "Value: undefined"
  console.log("String + undefined:", result)
}

// ============================================
// 5.2 多个字符串连接测试
// ============================================

/**
 * 测试多个值的字符串连接
 * @expect: 所有操作数转换为字符串并连接
 */
export function testMultipleStringConcatenation(): void {
  let a: number = 1
  let b: boolean = true

  let result = a + " is " + b + " value"
  // 结果: "1 is true value"
  console.log("Multiple concatenation:", result)
}

/**
 * 测试混合类型的复杂字符串连接
 * @expect: 正确转换和连接所有类型
 */
export function testComplexStringConcatenation(): void {
  let num: number = 42
  let str: string = "answer"
  let flag: boolean = false
  let nothing: null = null

  let result = "The " + str + " is " + num + ", correct? " + flag + ", nothing: " + nothing
  console.log("Complex concatenation:", result)
}

/**
 * 测试字符串连接的顺序
 * @expect: 从左到右计算
 */
export function testStringConcatenationOrder(): void {
  let result = 1 + 2 + "string"  // "3string"
  console.log("Order test 1:", result)

  let result2 = "string" + 1 + 2  // "string12"
  console.log("Order test 2:", result2)
}

/**
 * 测试字符串 += 运算符
 * @expect: 字符串追加
 */
export function testStringCompoundAssignment(): void {
  let s: string = "hello"
  s += " world"  // s 变为 "hello world"
  s += 123  // s 变为 "hello world123"
  console.log("String +=:", s)
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试空字符串的连接
 * @expect: 空字符串连接不改变原值
 */
export function testEmptyStringConcatenation(): void {
  let s: string = "hello"
  let result = s + ""  // "hello"
  console.log("Empty string concatenation:", result)
}

/**
 * 测试对象与字符串的连接
 * @expect: 对象调用 toString() 方法
 */
export function testObjectStringConcatenation(): void {
  let p = new Point(1, 2)
  let result = "Point is: " + p  // "Point is: Point(1, 2)"
  console.log("Object concatenation:", result)
}

/**
 * 测试数组的字符串连接
 * @expect: 数组转换为字符串表示
 */
export function testArrayStringConcatenation(): void {
  let arr: number[] = [1, 2, 3]
  let result = "Array: " + arr  // "Array: 1,2,3" 或类似
  console.log("Array concatenation:", result)
}

/**
 * 测试字符串模板的对比
 * @expect: 字符串模板与 + 连接功能相似但更清晰
 */
export function testStringTemplate(): void {
  let name: string = "ArkTS"
  let version: number = 1

  // 使用 + 连接
  let result1 = "Language: " + name + ", Version: " + version

  // 使用模板字符串
  let result2 = `Language: ${name}, Version: ${version}`

  console.log("Plus concatenation:", result1)
  console.log("Template:", result2)
}

/**
 * 测试 bigint 与字符串的连接
 * @expect: bigint 转换为字符串
 */
export function testBigintStringConcatenation(): void {
  let big: bigint = 12345678901234567890n
  let result = "Bigint: " + big
  console.log("Bigint concatenation:", result)
}

/**
 * 测试连续字符串连接的类型
 * @expect: 只要有一个操作数是字符串，结果就是字符串
 */
export function testStringConcatenationType(): void {
  let result: string = "a" + 1 + true + null
  console.log("String concatenation type: string, value:", result)
}

/**
 * 测试字符串与自定义类型的连接
 * @expect: 自定义类型调用 toString()
 */
export function testCustomTypeStringConcatenation(): void {
  let c: Color_String = Color_String.Red
  let result = "Color: " + c  // "Color: 0"
  console.log("Enum concatenation:", result)
}

/**
 * 测试字符串连接的性能考量
 * @expect: 多次连接会创建多个字符串对象
 */
export function testStringConcatenationPerformance(): void {
  let parts: string[] = ["a", "b", "c", "d"]
  let result: string = ""

  // 多次连接（性能较低）
  for (let i = 0; i < parts.length; i++) {
    result += parts[i]
  }

  console.log("Loop concatenation:", result)

  // 使用 join() 更高效
  let result2 = parts.join("")
  console.log("Join method:", result2)
}

/**
 * 测试数字与数字的加法 vs 字符串连接
 * @expect: 操作数的类型决定操作
 */
export function testAdditionVsConcatenation(): void {
  let num1: number = 1
  let num2: number = 2
  let str1: string = "1"
  let str2: string = "2"

  console.log("Number + Number:", num1 + num2)  // 3
  console.log("String + String:", str1 + str2)  // "12"
  console.log("Number + String:", num1 + str1)  // "11"
  console.log("String + Number:", str1 + num1)  // "11"
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== String Operators Context Tests ===")

  console.log("\n--- 5.1 String Concatenation ---")
  testStringNumberConcatenation()
  testStringBooleanConcatenation()
  testStringNullConcatenation()
  testStringUndefinedConcatenation()

  console.log("\n--- 5.2 Multiple String Concatenation ---")
  testMultipleStringConcatenation()
  testComplexStringConcatenation()
  testStringConcatenationOrder()
  testStringCompoundAssignment()

  console.log("\n--- Edge Cases ---")
  testEmptyStringConcatenation()
  testObjectStringConcatenation()
  testArrayStringConcatenation()
  testStringTemplate()
  testBigintStringConcatenation()
  testStringConcatenationType()
  testCustomTypeStringConcatenation()
  testStringConcatenationPerformance()
  testAdditionVsConcatenation()

  console.log("\n=== All String Operators Tests Passed ===")
}
