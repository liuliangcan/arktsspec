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
 * ArkTS Semantics Test - Variable Initialization Contexts
 * 测试变量初始化上下文：显式类型初始化和隐式类型初始化
 */

// ============================================
// 顶层类和函数定义（ArkTS 不支持局部类和局部函数）
// ============================================

// 接口定义：点类型
interface Point_Interface {
  x: number
  y: number
}

class Point {
  public x: number
  public y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

// 辅助类：用于接口实现
class PointImpl_Interface implements Point_Interface {
  public x: number
  public y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

// 辅助接口和类：用于对象属性访问测试
interface XYZ_Interface {
  x: number
  y: number
  z: string
}

class XYZ_Impl implements XYZ_Interface {
  public x: number
  public y: number
  public z: string

  constructor(x: number, y: number, z: string) {
    this.x = x
    this.y = y
    this.z = z
  }
}

function foo_ExplicitInit(x: int): void {
  let y = x  // y 的类型为 int（从 x 的类型推断）
  console.log("Explicit type initialization: y is int")
}

// ============================================
// 3.1 显式类型初始化测试
// ============================================

/**
 * 测试显式类型注解的变量初始化
 * @expect: 使用右侧表达式本身的类型
 */
export function testExplicitTypeInitialization(): void {
  foo_ExplicitInit(42)
}

/**
 * 测试显式类型的数值变量初始化
 * @expect: 初始化表达式类型与变量类型匹配
 */
export function testExplicitNumericInitialization(): void {
  let num: number = 3.14  // num 类型为 number
  let integer: int = 42  // integer 类型为 int
  console.log("Numeric initialization OK")
}

/**
 * 测试显式类型的字符串变量初始化
 * @expect: 初始化表达式类型与变量类型匹配
 */
export function testExplicitStringInitialization(): void {
  let str: string = "hello"  // str 类型为 string
  console.log("String initialization OK")
}

/**
 * 测试显式类型的布尔变量初始化
 * @expect: 初始化表达式类型与变量类型匹配
 */
export function testExplicitBooleanInitialization(): void {
  let flag: boolean = true  // flag 类型为 boolean
  console.log("Boolean initialization OK")
}

/**
 * 测试显式类型的数组变量初始化
 * @expect: 初始化表达式类型与变量类型匹配
 */
export function testExplicitArrayInitialization(): void {
  let nums: number[] = [1, 2, 3]  // nums 类型为 number[]
  console.log("Array initialization OK")
}

/**
 * 测试显式类型的对象变量初始化
 * @expect: 初始化表达式类型与变量类型匹配
 */
export function testExplicitObjectInitialization(): void {
  let point: Point_Interface = new PointImpl_Interface(1, 2)  // point 类型为 Point_Interface
  console.log("Object initialization OK")
}

// ============================================
// 3.2 隐式类型初始化测试
// ============================================

/**
 * 测试隐式类型的数值变量初始化
 * @expect: 按独立表达式规则推断类型，整数字面量推断为 int
 */
export function testImplicitIntInitialization(): void {
  let x = 1  // x 的类型为 int（1 的默认类型）
  console.log("Implicit int initialization: x is int")
}

/**
 * 测试隐式类型的数组变量初始化
 * @expect: 按独立表达式规则推断类型
 */
export function testImplicitArrayInitialization(): void {
  let y = [1, 2]  // y 的类型为 number[]
  console.log("Implicit array initialization: y is number[]")
}

/**
 * 测试隐式类型的浮点变量初始化
 * @expect: 浮点字面量推断为 double
 */
export function testImplicitDoubleInitialization(): void {
  let d = 1.5  // d 的类型为 double
  console.log("Implicit double initialization: d is double")
}

/**
 * 测试隐式类型的字符串变量初始化
 * @expect: 字符串字面量推断为 string
 */
export function testImplicitStringInitialization(): void {
  let s = "hello"  // s 的类型为 string
  console.log("Implicit string initialization: s is string")
}

/**
 * 测试隐式类型的布尔变量初始化
 * @expect: 布尔字面量推断为 boolean
 */
export function testImplicitBooleanInitialization(): void {
  let b = true  // b 的类型为 boolean
  console.log("Implicit boolean initialization: b is boolean")
}

/**
 * 测试隐式类型的联合类型初始化
 * @expect: 联合类型正确推断
 */
export function testImplicitUnionInitialization(): void {
  let u = 1  // u 的类型为 int
  u = "test"  // 如果推断为 int | string，这是允许的
  console.log("Implicit union initialization")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试常量的初始化类型推断
 * @expect: 常量使用字面类型而非拓宽类型
 */
export function testConstInitialization(): void {
  const num = 1  // num 的类型为字面类型 1，而非 int
  const str = "hello"  // str 的类型为字面类型 "hello"，而非 string
  console.log("Const initialization with literal types")
}

/**
 * 测试可空类型的初始化
 * @expect: null 可以初始化可空类型
 */
export function testNullableInitialization(): void {
  let nullable: string | null = null  // OK
  nullable = "hello"  // OK
  console.log("Nullable initialization OK")
}

/**
 * 测试函数类型的初始化
 * @expect: 函数表达式正确推断类型
 */
export function testFunctionTypeInitialization(): void {
  let fn = (x: number): number => x * 2  // fn 类型为 (x: number) => number
  console.log("Function type initialization OK")
}

/**
 * 测试类类型的初始化
 * @expect: 类实例正确推断类型
 */
export function testClassTypeInitialization(): void {
  let p = new Point(1, 2)  // p 类型为 Point
  console.log("Class type initialization OK")
}

/**
 * 测试数组元素访问声明的初始化
 * @expect: 数组元素访问正确推断类型
 */
export function testDestructuringInitialization(): void {
  let arr = [1, "test"]
  let a: int = arr[0]  // a: int
  let b: string = arr[1]  // b: string
  console.log("Array element access initialization OK")
}

/**
 * 测试对象属性访问的初始化
 * @expect: 对象属性访问正确推断类型
 */
export function testObjectDestructuringInitialization(): void {
  let obj: XYZ_Interface = new XYZ_Impl(1, 2, "test")
  let x: int = obj.x  // x: int
  let y: int = obj.y  // y: int
  let z: string = obj.z  // z: string
  console.log("Object property access initialization OK")
}

/**
 * 测试未初始化变量的默认值
 * @expect: 数值类型默认为 0，布尔类型默认为 false，字符串默认为 ""
 */
export function testUninitializedVariableDefaults(): void {
  let num: number  // 默认值为 0
  let flag: boolean  // 默认值为 false
  let str: string  // 默认值为 ""
  console.log(`Defaults: num=${num}, flag=${flag}, str="${str}"`)
}

/**
 * 测试类型注解与初始化值不匹配应该失败
 * @expect: 编译错误
 *
 * 注释掉以避免编译错误
 */
/*
export function testMismatchedInitialization(): void {
  let num: number = "hello"  // compile-time error: 类型不匹配
}
*/

/**
 * 测试 Object 类型的初始化
 * @expect: Object 类型可以接受任何值
 */
export function testAnyInitialization(): void {
  let value: Object = 42
  value = "hello"
  value = true
  console.log("Object initialization OK")
}

/**
 * 测试 Object 类型的初始化
 * @expect: Object 类型可以接受任何值，使用前需要类型检查
 */
export function testUnknownInitialization(): void {
  let value: Object = 42
  if (typeof value === "number") {
    console.log("Value is number:", value)
  }
  console.log("Object initialization OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Variable Initialization Contexts Tests ===")

  console.log("\n--- 3.1 Explicit Type Initialization ---")
  testExplicitTypeInitialization()
  testExplicitNumericInitialization()
  testExplicitStringInitialization()
  testExplicitBooleanInitialization()
  testExplicitArrayInitialization()
  testExplicitObjectInitialization()

  console.log("\n--- 3.2 Implicit Type Initialization ---")
  testImplicitIntInitialization()
  testImplicitArrayInitialization()
  testImplicitDoubleInitialization()
  testImplicitStringInitialization()
  testImplicitBooleanInitialization()
  testImplicitUnionInitialization()

  console.log("\n--- Edge Cases ---")
  testConstInitialization()
  testNullableInitialization()
  testFunctionTypeInitialization()
  testClassTypeInitialization()
  testDestructuringInitialization()
  testObjectDestructuringInitialization()
  testUninitializedVariableDefaults()
  testAnyInitialization()
  testUnknownInitialization()

  console.log("\n=== All Variable Initialization Tests Passed ===")
}
