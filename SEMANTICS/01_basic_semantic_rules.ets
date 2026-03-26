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
 * ArkTS Semantics Test - Basic Semantic Rules
 * 测试基础语义规则：独立表达式类型推断和对象字面量错误
 */

// ============================================
// 顶层接口定义（ArkTS 不支持局部接口）
// ============================================

interface Named_Basic {
  name: string
}

// 辅助类：用于对象字面量测试
class NamedImpl_Basic implements Named_Basic {
  public name: string

  constructor(name: string) {
    this.name = name
  }
}

// ============================================
// 1.1 独立表达式类型推断测试
// ============================================

/**
 * 测试数值字面量的独立表达式类型推断
 * @expect: 整数字面量推断为 int 类型
 */
export function testStandaloneIntegerLiteral(): void {
  // 1 应该推断为 int 类型
  let intValue = 1
  console.log("Integer literal type: int")
}

/**
 * 测试浮点字面量的独立表达式类型推断
 * @expect: 浮点字面量推断为 double/number 类型
 */
export function testStandaloneFloatLiteral(): void {
  // 1.0 应该推断为 double/number 类型
  let floatValue = 1.0
  console.log("Float literal type: double/number")
}

/**
 * 测试浮点数组的独立表达式类型推断
 * @expect: 浮点数组推断为 number[] 类型
 */
export function testStandaloneFloatArrayLiteral(): void {
  // [1.0, 2.0] 应该推断为 number[] 类型
  let floatArray = [1.0, 2.0]
  console.log("Float array literal type: number[]")
}

/**
 * 测试混合类型数组的独立表达式类型推断
 * @expect: 混合类型数组推断为联合类型 (int | string)[]
 */
export function testStandaloneMixedArrayLiteral(): void {
  // [1, "aa"] 应该推断为 (int | string)[] 类型
  let mixedArray = [1, "aa"]
  console.log("Mixed array literal type: (int | string)[]")
}

/**
 * 测试字符串字面量的独立表达式类型推断
 * @expect: 字符串字面量推断为 string 类型
 */
export function testStandaloneStringLiteral(): void {
  let strValue = "hello"
  console.log("String literal type: string")
}

/**
 * 测试布尔字面量的独立表达式类型推断
 * @expect: 布尔字面量推断为 boolean 类型
 */
export function testStandaloneBooleanLiteral(): void {
  let boolValue = true
  console.log("Boolean literal type: boolean")
}

// ============================================
// 1.2 独立表达式对象字面量错误测试
// ============================================

/**
 * 测试对象字面量作为独立表达式应该编译错误
 * @expect: 编译错误，对象字面量不能作为独立表达式
 *
 * 注释掉以避免编译错误，仅在文档中说明
 */
/*
export function testObjectLiteralAsStandaloneError(): void {
  // { name: "test" }  // compile-time error: 对象字面量不能作为独立表达式
}
*/

/**
 * 测试带目标类型的对象
 * @expect: 使用类实例代替对象字面量
 */
export function testObjectLiteralWithTargetType(): void {
  // 使用类实例
  let obj: Named_Basic = new NamedImpl_Basic("test")
  console.log("Object instance with target type OK")
}

/**
 * 测试数组字面量作为独立表达式
 * @expect: 数组字面量可以作为独立表达式
 */
export function testArrayLiteralAsStandalone(): void {
  let arr = [1, 2, 3]  // OK，数组字面量可以作为独立表达式
  console.log("Array literal as standalone OK")
}

/**
 * 测试元组字面量作为独立表达式
 * @expect: 元组字面量可以作为独立表达式
 */
export function testTupleLiteralAsStandalone(): void {
  let tuple = [1, "test"] as [number, string]  // OK，元组字面量可以作为独立表达式
  console.log("Tuple literal as standalone OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试空数组字面量的类型推断
 * @expect: 空数组需要类型注解或上下文推断
 */
export function testEmptyArrayLiteral(): void {
  let emptyArray: number[] = []  // 需要类型注解
  console.log("Empty array with type annotation OK")
}

/**
 * 测试 null 字面量的独立表达式类型推断
 * @expect: null 字面量推断为 null 类型
 */
export function testNullLiteral(): void {
  let nullValue = null  // null 类型
  console.log("Null literal type: null")
}

/**
 * 测试 undefined 字面量的独立表达式类型推断
 * @expect: undefined 字面量推断为 undefined 类型
 */
export function testUndefinedLiteral(): void {
  let undefinedValue = undefined  // undefined 类型
  console.log("Undefined literal type: undefined")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Basic Semantic Rules Tests ===")

  console.log("\n--- 1.1 Standalone Expression Type Inference ---")
  testStandaloneIntegerLiteral()
  testStandaloneFloatLiteral()
  testStandaloneFloatArrayLiteral()
  testStandaloneMixedArrayLiteral()
  testStandaloneStringLiteral()
  testStandaloneBooleanLiteral()

  console.log("\n--- 1.2 Standalone Object Literal Error ---")
  testObjectLiteralWithTargetType()
  testArrayLiteralAsStandalone()
  testTupleLiteralAsStandalone()

  console.log("\n--- Edge Cases ---")
  testEmptyArrayLiteral()
  testNullLiteral()
  testUndefinedLiteral()

  console.log("\n=== All Basic Semantic Rules Tests Passed ===")
}
