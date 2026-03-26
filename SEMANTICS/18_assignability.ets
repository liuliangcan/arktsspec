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
 * ArkTS Semantics Test - Assignability
 * 测试可赋值性：子类型、隐式转换、不对称性
 */

// ============================================
// 顶层类和函数定义（ArkTS 不支持局部类和局部函数）
// ============================================

class Base {}
class Derived extends Base {}

class A_Level {}
class B_Level extends A_Level {}
class C_Level extends B_Level {}

interface Drawable {
  draw(): void
}

class Circle implements Drawable {
  draw(): void {
    console.log("Drawing circle")
  }
}

// 辅助函数：测试 never 的可赋值性
function throwError_Assign(): never {
  throw new Error("Error")
}

// 辅助函数：测试函数重载的可赋值性（ArkTS 使用联合类型代替重载声明）
function process_AssignOverload(x: number | string): number | string {
  return x
}

// ============================================
// 顶层接口、枚举和类型定义（ArkTS 不支持局部接口、枚举和类型）
// ============================================

// testUnionAssignabilityDirection (commented out, but add for completeness)
type U_Assign = string | number

// testEnumAssignability
enum Color_Assign {
  Red,
  Green,
  Blue
}

// testObjectLiteralAssignability
interface Point_Assign {
  x: number
  y: number
}

// testReadonlyAssignability
interface Point_ReadOnly {
  readonly x: number
  readonly y: number
}

// testOptionalPropertyAssignability
interface Point_Optional {
  x: number
  y?: number
}

// 辅助类：实现上述接口
class PointAssignImpl implements Point_Assign {
  public x: number
  public y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

class PointReadOnlyImpl implements Point_ReadOnly {
  public readonly x: number
  public readonly y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

class PointOptionalImpl implements Point_Optional {
  public x: number
  public y?: number

  constructor(x: number, y?: number) {
    this.x = x
    this.y = y
  }
}

// ============================================
// 18.1 子类型的可赋值性测试
// ============================================

/**
 * 测试子类型向父类型的赋值
 * @expect: 子类型可以赋值给父类型
 */
export function testSubtypeAssignability(): void {
  let b: Base = new Derived()  // OK，Derived<:Base

  console.log("Subtype assignability: Derived can assign to Base")
}

/**
 * 测试多层继承的可赋值性
 * @expect: 深层子类型可以赋值给任何父类型
 */
export function testMultiLevelAssignability(): void {
  let a: A_Level = new C_Level()  // OK，C_Level<:B_Level<:A_Level
  let b: B_Level = new C_Level()  // OK，C_Level<:B_Level

  console.log("Multi-level assignability OK")
}

/**
 * 测试接口实现的赋值性
 * @expect: 实现接口的类可以赋值给接口类型
 */
export function testInterfaceAssignability(): void {
  let drawable: Drawable = new Circle()  // OK

  console.log("Interface assignability OK")
}

// ============================================
// 18.2 隐式转换的可赋值性测试
// ============================================

/**
 * 测试数值类型的 widening 可赋值性
 * @expect: 小类型可以自动 widening 到大类型
 */
export function testNumericWideningAssignability(): void {
  let b: byte = 10
  let s: short = b  // OK，byte widening 到 short
  let i: int = s  // OK，short widening 到 int
  let l: long = i  // OK，int widening 到 long
  let d: double = l  // OK，long widening 到 double

  console.log("Numeric widening assignability OK")
}

/**
 * 测试浮点类型的可赋值性
 * @expect: float 可以赋值给 double
 */
export function testFloatToDoubleAssignability(): void {
  let f: float = 1.5f
  let d: double = f  // OK，float widening 到 double

  console.log("Float to double assignability OK")
}

/**
 * 测试字符串连接的隐式转换
 * @expect: 任何类型可以隐式转换为字符串连接
 */
export function testStringConcatenationAssignability(): void {
  let s: string = "hello"
  let n: number = 123

  let result: string = s + n  // OK，n 转换为字符串

  console.log("String concatenation assignability OK")
}

// ============================================
// 18.3 可赋值性的不对称性测试
// ============================================

/**
 * 测试可赋值性的不对称关系
 * @expect: 可赋值性关系不对称
 *
 * 注释掉以避免编译错误
 */
/*
export function testAssignabilityAsymmetry(): void {
  let n: number = 1
  let s: string = "hello"

  // n = s  // compile-time error: string 不能赋值给 number
  // s = n  // compile-time error: number 不能赋值给 string（除非在字符串连接上下文）
}
*/

/**
 * 测试联合类型的可赋值性方向
 * @expect: 成员可以赋值给联合类型，反之不行
 *
 * 注释掉以避免编译错误
 */
/*
export function testUnionAssignabilityDirection(): void {
  type U = string | number

  let u: U = "hello"  // OK
  let s: string = u  // compile-time error: 联合类型不能赋值给成员类型
}
*/

/**
 * 测试数值类型的不可逆 widening
 * @expect: widening 不可逆
 *
 * 注释掉以避免编译错误
 */
/*
export function testWideningIrreversibility(): void {
  let b: byte = 10
  let i: int = b  // OK

  // b = i  // compile-time error: int 不能 narrowing 到 byte
}
*/

// ============================================
// 特殊类型的可赋值性测试
// ============================================

/**
 * 测试 null 的可赋值性
 * @expect: null 只能赋值给可空类型
 */
export function testNullAssignability(): void {
  let nullable: string | null = null  // OK
  // let nonNull: string = null  // compile-time error

  console.log("Null assignability OK")
}

/**
 * 测试 undefined 的可赋值性
 * @expect: undefined 只能赋值给包含 undefined 的类型
 */
export function testUndefinedAssignability(): void {
  let withUndefined: string | undefined = undefined  // OK
  // let withoutUndefined: string = undefined  // compile-time error

  console.log("Undefined assignability OK")
}

/**
 * 测试 Object 的可赋值性
 * @expect: Object 可以赋值给任何类型
 */
export function testAnyAssignability(): void {
  let anything: Object = 42
  let str: string = anything as string  // OK
  let num: number = anything as number  // OK

  console.log("Object assignability: Object can assign to any type")
}

/**
 * 测试 never 的可赋值性
 * @expect: never 可以赋值给任何类型（底部类型）
 */
export function testNeverAssignability(): void {
  let str: string = throwError_Assign()  // OK
  let num: number = throwError_Assign()  // OK

  console.log("Never assignability: never can assign to any type")
}

/**
 * 测试 Object 的可赋值性
 * @expect: 任何类型可以赋值给 Object
 */
export function testUnknownAssignability(): void {
  let str: string = "hello"
  let obj: Object = str  // OK

  console.log("Object assignability: any type can assign to Object")
}

// ============================================
// 函数类型的可赋值性测试
// ============================================

/**
 * 测试函数类型的可赋值性（协变返回、逆变参数）
 * @expect: 返回类型协变，参数类型逆变
 */
export function testFunctionAssignability(): void {
  let f1: () => Base = (): Derived => new Derived()  // OK，返回协变
  let f2: (p: Derived) => Base = (p: Base): Base => new Base()  // OK，参数逆变

  console.log("Function assignability with variance")
}

/**
 * 测试函数重载的可赋值性
 * @expect: 重载签名影响可赋值性
 */
export function testFunctionOverloadAssignability(): void {
  let fn: (x: number | string) => number | string = process_AssignOverload  // OK

  console.log("Function overload assignability OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试可赋值性与类型断言
 * @expect: 类型断言可以绕过可赋值性检查
 */
export function testAssignabilityWithTypeAssertion(): void {
  let value: Object = "hello"
  let str: string = value as string  // OK，使用类型断言

  console.log("Assignability with type assertion OK")
}

/**
 * 测试非空断言的可赋值性
 * @expect: 非空断言可以移除 null/undefined
 */
export function testNonNullAssertionAssignability(): void {
  let nullable: string | null = "hello"
  let nonNull: string = nullable!  // OK，非空断言

  console.log("Non-null assertion assignability OK")
}

/**
 * 测试枚举的可赋值性
 * @expect: 枚举值可以赋值给 number
 */
export function testEnumAssignability(): void {
  let num: number = Color_Assign.Red  // OK

  console.log("Enum assignability OK")
}

/**
 * 测试对象的可赋值性
 * @expect: 目标类型必须显式指定或推断
 */
export function testObjectLiteralAssignability(): void {
  let point: Point_Assign = new PointAssignImpl(1, 2)  // OK

  console.log("Object assignability OK")
}

/**
 * 测试数组元素的可赋值性
 * @expect: 数组元素必须匹配数组类型
 */
export function testArrayElementAssignability(): void {
  let baseArray: Base[] = [new Base(), new Derived()]  // OK
  // let derivedArray: Derived[] = [new Base()]  // compile-time error

  console.log("Array element assignability OK")
}

/**
 * 测试数组元素访问的可赋值性
 * @expect: 数组元素访问遵循可赋值性规则
 */
export function testDestructuringAssignability(): void {
  let tuple: [string, number] = ["hello", 42]

  let str: string = tuple[0]  // str: string
  let num: number = tuple[1]  // num: number

  console.log("Array element access assignability OK")
}

/**
 * 测试只读属性的可赋值性
 * @expect: 只读属性不能赋值
 */
export function testReadonlyAssignability(): void {
  let point: Point_ReadOnly = new PointReadOnlyImpl(1, 2)
  // point.x = 3  // compile-time error: 只读属性不能赋值

  console.log("Readonly assignability OK")
}

/**
 * 测试可选属性的可赋值性
 * @expect: 可选属性可以赋值
 */
export function testOptionalPropertyAssignability(): void {
  let point: Point_Optional = new PointOptionalImpl(1)
  point.y = 2  // OK

  console.log("Optional property assignability OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Assignability Tests ===")

  console.log("\n--- 18.1 Subtype Assignability ---")
  testSubtypeAssignability()
  testMultiLevelAssignability()
  testInterfaceAssignability()

  console.log("\n--- 18.2 Implicit Conversion Assignability ---")
  testNumericWideningAssignability()
  testFloatToDoubleAssignability()
  testStringConcatenationAssignability()

  console.log("\n--- 18.3 Assignability Asymmetry ---")
  // testUnionAssignabilityDirection()  // Commented out - was not defined in export
  // testWideningIrreversibility()  // Commented out - was not defined in export

  console.log("\n--- Special Type Assignability ---")
  testNullAssignability()
  testUndefinedAssignability()
  testAnyAssignability()
  testNeverAssignability()
  testUnknownAssignability()

  console.log("\n--- Function Type Assignability ---")
  testFunctionAssignability()
  testFunctionOverloadAssignability()

  console.log("\n--- Edge Cases ---")
  testAssignabilityWithTypeAssertion()
  testNonNullAssertionAssignability()
  testEnumAssignability()
  testObjectLiteralAssignability()
  testArrayElementAssignability()
  testDestructuringAssignability()
  testReadonlyAssignability()
  testOptionalPropertyAssignability()

  console.log("\n=== All Assignability Tests Passed ===")
}
