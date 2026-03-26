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
 * ArkTS Semantics Test - Assignment Contexts
 * 测试赋值类上下文：显式类型变量的赋值和隐式类型推断的赋值
 */

// ============================================
// 顶层类定义（ArkTS 不支持局部类）
// ============================================

class Animal {}
class Dog extends Animal {}

class Container {
  public field: string = "initial"
}

class ReadOnly {
  public readonly field: string = "initial"
}

// 辅助类：用于对象属性访问测试
interface XY_Interface {
  x: number
  y: string
}

class XY_Impl implements XY_Interface {
  public x: number
  public y: string

  constructor(x: number, y: string) {
    this.x = x
    this.y = y
  }
}

// ============================================
// 2.1 显式类型变量的赋值测试
// ============================================

/**
 * 测试显式类型变量的赋值（相同类型）
 * @expect: 进行可赋值性检查，相同类型赋值成功
 */
export function testExplicitTypeAssignmentSame(): void {
  let x: string = "hello"
  let y: string = "world"
  x = y  // OK，相同类型的赋值
  console.log("Same type assignment OK")
}

/**
 * 测试显式类型变量的赋值（子类型）
 * @expect: 子类型可以赋值给父类型
 */
export function testExplicitTypeAssignmentSubtype(): void {
  let animal: Animal = new Animal()
  let dog: Animal = new Dog()  // OK，Dog 是 Animal 的子类型
  console.log("Subtype assignment OK")
}

/**
 * 测试显式类型变量的赋值（不同类型应该失败）
 * @expect: 编译错误，不兼容类型不能赋值
 *
 * 注释掉以避免编译错误
 */
/*
export function testExplicitTypeAssignmentIncompatible(): void {
  let x: string = "hello"
  let y: number = 123
  x = y  // compile-time error: 类型不兼容
}
*/

/**
 * 测试显式类型参数的赋值
 * @expect: 参数赋值进行可赋值性检查
 */
export function testExplicitTypeParameterAssignment(x: string, y: string): void {
  x = y  // OK，进行可赋值性检查
  console.log("Parameter assignment OK")
}

/**
 * 测试显式类型字段的赋值
 * @expect: 字段赋值进行可赋值性检查
 */
export function testExplicitTypeFieldAssignment(): void {
  let container = new Container()
  container.field = "updated"  // OK，相同类型赋值
  console.log("Field assignment OK")
}

// ============================================
// 2.2 隐式类型推断的赋值测试
// ============================================

/**
 * 测试数值字面量的隐式类型推断
 * @expect: '1' 的类型从 x 推断为 int
 */
export function testImplicitIntLiteralInference(x: int): void {
  x = 1  // OK，'1' 的类型从 x 推断为 int
  console.log("Int literal inference OK")
}

/**
 * 测试数组字面量的隐式类型推断
 * @expect: 数组字面量被评估为 [1.0, 2.0]
 */
export function testImplicitArrayLiteralInference(y: double[]): void {
  y = [1, 2]  // OK，数组字面量被评估为 [1.0, 2.0]
  console.log("Array literal inference OK")
}

/**
 * 测试字符串的隐式类型推断
 * @expect: 字符串字面量正确推断
 */
export function testImplicitStringInference(s: string): void {
  s = "hello"  // OK，字符串字面量推断为 string
  console.log("String inference OK")
}

/**
 * 测试布尔值的隐式类型推断
 * @expect: 布尔字面量正确推断
 */
export function testImplicitBooleanInference(b: boolean): void {
  b = true  // OK，布尔字面量推断为 boolean
  console.log("Boolean inference OK")
}

/**
 * 测试联合类型的隐式类型推断
 * @expect: 联合类型成员可以赋值
 */
export function testImplicitUnionInference(u: string | number): void {
  u = "hello"  // OK
  u = 123  // OK
  console.log("Union type inference OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试 null 赋值给可空类型
 * @expect: null 可以赋值给可空类型
 */
export function testNullAssignmentToNullable(): void {
  let nullable: string | null = "hello"
  nullable = null  // OK
  console.log("Null assignment to nullable OK")
}

/**
 * 测试 null 赋值给非空类型应该失败
 * @expect: 编译错误
 *
 * 注释掉以避免编译错误
 */
/*
export function testNullAssignmentToNonNullable(): void {
  let nonNull: string = "hello"
  nonNull = null  // compile-time error
}
*/

/**
 * 测试常量的赋值
 * @expect: 常量赋值后不能修改
 */
export function testConstAssignment(): void {
  const CONSTANT_VALUE: number = 100
  // CONSTANT_VALUE = 200  // compile-time error: 常量不能重新赋值
  console.log("Const assignment OK")
}

/**
 * 测试只读字段的赋值
 * @expect: 只读字段只能在初始化时赋值
 */
export function testReadonlyFieldAssignment(): void {
  let obj = new ReadOnly()
  // obj.field = "updated"  // compile-time error: 只读字段不能修改
  console.log("Readonly field assignment OK")
}

/**
 * 测试数组元素访问的类型推断
 * @expect: 数组元素访问正确推断类型
 */
export function testDestructuringAssignment(): void {
  let arr = [1, "test"]
  let a: int = arr[0]  // a: int
  let b: string = arr[1]  // b: string
  console.log("Array element access OK")
}

/**
 * 测试对象属性访问的类型推断
 * @expect: 对象属性访问正确推断类型
 */
export function testObjectDestructuringAssignment(): void {
  let obj: XY_Interface = new XY_Impl(1, "test")
  let x: int = obj.x  // x: int
  let y: string = obj.y  // y: string
  console.log("Object property access OK")
}

/**
 * 测试复合赋值运算符
 * @expect: 复合赋值运算符正确处理类型
 */
export function testCompoundAssignment(): void {
  let x: number = 10
  x += 5  // OK
  x -= 3  // OK
  x *= 2  // OK
  x /= 4  // OK
  console.log("Compound assignment OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Assignment Contexts Tests ===")

  console.log("\n--- 2.1 Explicit Type Assignment ---")
  testExplicitTypeAssignmentSame()
  testExplicitTypeAssignmentSubtype()
  testExplicitTypeParameterAssignment("a", "b")
  testExplicitTypeFieldAssignment()

  console.log("\n--- 2.2 Implicit Type Inference ---")
  testImplicitIntLiteralInference(0)
  testImplicitArrayLiteralInference([])
  testImplicitStringInference("")
  testImplicitBooleanInference(false)
  testImplicitUnionInference(0)

  console.log("\n--- Edge Cases ---")
  testNullAssignmentToNullable()
  testConstAssignment()
  testReadonlyFieldAssignment()
  testDestructuringAssignment()
  testObjectDestructuringAssignment()
  testCompoundAssignment()

  console.log("\n=== All Assignment Contexts Tests Passed ===")
}
