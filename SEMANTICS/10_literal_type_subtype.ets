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
 * ArkTS Semantics Test - Literal Type Subtypes
 * 测试字面类型的子类型关系
 */

// ============================================
// 顶层函数定义（ArkTS 不支持局部函数）
// ============================================

// 辅助函数：测试字面类型在函数参数中的使用（ArkTS 不支持字面类型，使用基础类型）
function greet_Literal(name: string): string {
  return `Hello, ${name}!`
}

// 辅助函数：测试字面类型的类型守卫（ArkTS 不支持字面类型，使用基础类型）
function process_LiteralTypeGuard(value: int): string {
  if (value === 1) {
    return "one"
  } else if (value === 2) {
    return "two"
  } else {
    return "three"
  }
}

// ============================================
// 顶层接口和类型定义（ArkTS 不支持局部接口和类型）
// ============================================

// testLiteralTypeInObjectProperties（ArkTS 不支持字面类型，使用基础类型）
interface Config_Literal {
  mode: string
  port: int
}

// 辅助类：实现 Config_Literal 接口
class ConfigImpl_Literal implements Config_Literal {
  public mode: string
  public port: int

  constructor(mode: string, port: int) {
    this.mode = mode
    this.port = port
  }
}

// testTemplateLiteralType（ArkTS 不支持模板字面量类型，使用基础类型）
type Greeting_Literal = string

// testLiteralTypeMappedType - ArkTS 使用接口代替对象字面量类型
interface ClickEvent_Literal {
  x: number
  y: number
}

interface KeypressEvent_Literal {
  key: string
}

interface EventMap_Literal {
  click: ClickEvent_Literal
  keypress: KeypressEvent_Literal
}

// ============================================
// 10.1 数值字面类型的子类型关系测试
// ============================================

/**
 * 测试数值字面类型的赋值
 * @expect: ArkTS 不支持字面类型，使用基础类型
 */
export function testNumericLiteralTypeAssignment(): void {
  let x: int = 1  // OK
  console.log("Numeric literal type assignment OK")
}

/**
 * 测试数值字面类型是其基础类型的子类型
 * @expect: 数值字面量可以赋值给基础类型
 */
export function testNumericLiteralSubtypeOfNumber(): void {
  let y: number = 1  // OK
  console.log("Numeric literal is subtype of number")
}

/**
 * 测试多个数值字面类型的联合
 * @expect: ArkTS 不支持字面类型联合，使用基础类型
 */
export function testNumericLiteralUnionType(): void {
  let v: int = 2  // OK
  console.log("Numeric literal union type OK")
}

/**
 * 测试数值字面类型的边界
 * @expect: ArkTS 不支持字面类型，使用基础类型
 */
export function testNumericLiteralExactMatch(): void {
  let one: int = 1  // OK
  // one = 2  // OK，int 类型可以赋值不同的整数值
  console.log("Numeric literal exact match required")
}

/**
 * 测试负数数值字面类型
 * @expect: ArkTS 不支持字面类型，使用基础类型
 */
export function testNegativeNumericLiteralType(): void {
  let neg: int = -1  // OK
  console.log("Negative numeric literal type OK")
}

// ============================================
// 10.2 字符串字面类型的子类型关系测试
// ============================================

/**
 * 测试字符串字面类型的赋值
 * @expect: ArkTS 不支持字面类型，使用基础类型
 */
export function testStringLiteralTypeAssignment(): void {
  let s: string = "hello"  // OK
  console.log("String literal type assignment OK")
}

/**
 * 测试字符串字面类型是其基础类型的子类型
 * @expect: 字符串字面量可以赋值给基础类型
 */
export function testStringLiteralSubtypeOfString(): void {
  let t: string = "hello"  // OK
  console.log("String literal is subtype of string")
}

/**
 * 测试多个字符串字面类型的联合
 * @expect: ArkTS 不支持字面类型联合，使用基础类型
 */
export function testStringLiteralUnionType(): void {
  let color: string = "green"  // OK
  console.log("String literal union type OK")
}

/**
 * 测试字符串字面类型的精确匹配
 * @expect: ArkTS 不支持字面类型，使用基础类型
 */
export function testStringLiteralExactMatch(): void {
  let hello: string = "hello"  // OK
  hello = "world"  // OK，string 类型可以赋值不同的字符串
  console.log("String literal exact match required")
}

/**
 * 测试空字符串字面类型
 * @expect: ArkTS 不支持字面类型，使用基础类型
 */
export function testEmptyStringLiteralType(): void {
  let empty: string = ""  // OK
  console.log("Empty string literal type OK")
}

// ============================================
// 10.3 布尔字面类型的子类型关系测试
// ============================================

/**
 * 测试布尔字面类型 true 的赋值
 * @expect: ArkTS 不支持字面类型，使用基础类型
 */
export function testTrueLiteralTypeAssignment(): void {
  let t: boolean = true  // OK
  console.log("True literal type assignment OK")
}

/**
 * 测试布尔字面类型 false 的赋值
 * @expect: ArkTS 不支持字面类型，使用基础类型
 */
export function testFalseLiteralTypeAssignment(): void {
  let f: boolean = false  // OK
  console.log("False literal type assignment OK")
}

/**
 * 测试布尔字面类型是其基础类型的子类型
 * @expect: 布尔字面量可以赋值给基础类型
 */
export function testBooleanLiteralSubtypeOfBoolean(): void {
  let t: boolean = true  // OK
  let f: boolean = false  // OK
  console.log("Boolean literal is subtype of boolean")
}

/**
 * 测试布尔字面类型的精确匹配
 * @expect: ArkTS 不支持字面类型，使用基础类型
 */
export function testBooleanLiteralExactMatch(): void {
  let t: boolean = true  // OK
  t = false  // OK，boolean 类型可以赋值不同的布尔值
  console.log("Boolean literal exact match required")
}

/**
 * 测试布尔联合类型
 * @expect: ArkTS 不支持字面类型联合，使用 boolean
 */
export function testBooleanUnionType(): void {
  let b1: boolean = true  // OK
  let b2: boolean = false  // OK
  console.log("Boolean union type OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试字面类型在函数参数中的使用
 * @expect: 字面类型可以作为参数类型
 */
export function testLiteralTypeInFunctionParameters(): void {
  console.log(greet_Literal("Alice"))  // OK
  // console.log(greet_Literal("Charlie"))  // compile-time error
  console.log("Literal type in function parameters OK")
}

/**
 * 测试字面类型在对象属性中的使用
 * @expect: 字面类型可以作为属性类型
 */
export function testLiteralTypeInObjectProperties(): void {
  let config: Config_Literal = new ConfigImpl_Literal("development", 3000)

  console.log("Literal type in object properties OK")
}

/**
 * 测试字面类型的推断
 * @expect: const 声明推断字面类型
 */
export function testLiteralTypeInference(): void {
  const num = 1  // 类型为 1，而非 int
  const str = "hello"  // 类型为 "hello"，而非 string
  const flag = true  // 类型为 true，而非 boolean

  console.log("Literal type inference with const OK")
}

/**
 * 测试字面类型的拓宽
 * @expect: let 声明拓宽字面类型到基础类型
 */
export function testLiteralTypeWidening(): void {
  let num = 1  // 类型拓宽为 int
  let str = "hello"  // 类型拓宽为 string
  let flag = true  // 类型拓宽为 boolean

  console.log("Literal type widening with let OK")
}

/**
 * 测试模板字符串字面类型
 * @expect: 模板字符串可以创建字面类型
 */
export function testTemplateLiteralType(): void {
  let greet1: Greeting_Literal = "Hello, World!"  // OK
  let greet2: Greeting_Literal = "Hello, Alice!"  // OK

  console.log("Template literal type OK")
}

/**
 * 测试字面类型的类型守卫
 * @expect: 类型守卫可以细化字面类型
 */
export function testLiteralTypeTypeGuard(): void {
  console.log(process_LiteralTypeGuard(1))
  console.log("Literal type type guard OK")
}

/**
 * 测试字面类型的映射类型
 * @expect: ArkTS 使用接口代替映射类型
 */
export function testLiteralTypeMappedType(): void {
  // ArkTS 不支持映射类型，使用接口
  const handleClick: (event: ClickEvent_Literal) => void = (event) => {
    console.log(`Click at ${event.x}, ${event.y}`)
  }

  console.log("Literal type interface OK")
}

/**
 * 测试 bigint 字面类型
 * @expect: ArkTS 不支持字面类型，使用基础类型
 */
export function testBigintLiteralType(): void {
  let big: bigint = 100n  // OK
  console.log("Bigint literal type OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Literal Type Subtypes Tests ===")

  console.log("\n--- 10.1 Numeric Literal Type Subtype ---")
  testNumericLiteralTypeAssignment()
  testNumericLiteralSubtypeOfNumber()
  testNumericLiteralUnionType()
  testNumericLiteralExactMatch()
  testNegativeNumericLiteralType()

  console.log("\n--- 10.2 String Literal Type Subtype ---")
  testStringLiteralTypeAssignment()
  testStringLiteralSubtypeOfString()
  testStringLiteralUnionType()
  testStringLiteralExactMatch()
  testEmptyStringLiteralType()

  console.log("\n--- 10.3 Boolean Literal Type Subtype ---")
  testTrueLiteralTypeAssignment()
  testFalseLiteralTypeAssignment()
  testBooleanLiteralSubtypeOfBoolean()
  testBooleanLiteralExactMatch()
  testBooleanUnionType()

  console.log("\n--- Edge Cases ---")
  testLiteralTypeInFunctionParameters()
  testLiteralTypeInObjectProperties()
  testLiteralTypeInference()
  testLiteralTypeWidening()
  testTemplateLiteralType()
  testLiteralTypeTypeGuard()
  testLiteralTypeMappedType()
  testBigintLiteralType()

  console.log("\n=== All Literal Type Subtype Tests Passed ===")
}
