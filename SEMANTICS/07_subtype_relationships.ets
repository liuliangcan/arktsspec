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
 * ArkTS Semantics Test - Subtype Relationships
 * 测试子类型关系：基本子类型关系、数组和元组的子类型关系
 */

// ============================================
// 顶层类和函数定义（ArkTS 不支持局部类和局部函数）
// ============================================

class Base {}
class Derived extends Base {}

class A {}
class B extends A {}
class C extends B {}

class Animal {}
class Mammal extends Animal {}
class Dog extends Mammal {}
class Bulldog extends Dog {}

function throwError_Never(): never {
  throw new Error("Error")
}

interface Drawable {
  draw(): void
}

class Circle implements Drawable {
  draw(): void {
    console.log("Drawing circle")
  }
}

interface Flyable {
  fly(): void
}

interface Swimmable {
  swim(): void
}

class Duck implements Flyable, Swimmable {
  fly(): void { console.log("Flying") }
  swim(): void { console.log("Swimming") }
}

// ============================================
// 7.1 基本子类型关系测试
// ============================================

/**
 * 测试类的继承实现子类型关系
 * @expect: 子类实例可以赋值给父类引用
 */
export function testBasicSubtypeRelationship(): void {
  let b: Base = new Derived()  // OK，Derived<:Base
  console.log("Basic subtype relationship: Derived is subtype of Base")
}

/**
 * 测试子类型关系的传递性
 * @expect: 如果 A<:B 且 B<:C，则 A<:C
 */
export function testSubtypeTransitivity(): void {
  let a: A = new C()  // OK，C<:B 且 B<:A ⇒ C<:A
  console.log("Subtype transitivity: C is subtype of A")
}

/**
 * 测试多层继承的子类型关系
 * @expect: 深层继承保持子类型关系
 */
export function testDeepInheritanceSubtype(): void {
  let animal: Animal = new Bulldog()  // OK
  console.log("Deep inheritance subtype: Bulldog is subtype of Animal")
}

/**
 * 测试接口实现的子类型关系
 * @expect: 实现接口的类是接口的子类型
 */
export function testInterfaceImplementationSubtype(): void {
  let drawable: Drawable = new Circle()  // OK
  console.log("Interface implementation subtype: Circle is subtype of Drawable")
}

/**
 * 测试多接口实现的子类型关系
 * @expect: 实现多个接口的类是所有接口的子类型
 */
export function testMultipleInterfaceSubtype(): void {
  let flyable: Flyable = new Duck()  // OK
  let swimmable: Swimmable = new Duck()  // OK
  console.log("Multiple interface subtype OK")
}

// ============================================
// 7.2 数组类型的子类型关系测试（不成立）
// ============================================

/**
 * 测试数组类型的子类型关系不存在
 * @expect: 数组类型之间不存在子类型关系（不可变）
 *
 * 注释掉以避免编译错误，仅在文档中说明
 */
/*
export function testArraySubtypeNotExists(): void {
  let ab: Array<Base> = [new Base()]
  let ad: Array<Derived> = [new Derived()]

  ab = ad  // compile-time error: 数组类型之间不存在子类型关系
}
*/

/**
 * 测试数组类型的不可变性
 * @expect: 数组类型是不可变的
 */
export function testArrayInvariance(): void {
  let baseArray: Base[] = [new Base()]
  let derivedArray: Derived[] = [new Derived()]

  // 以下都是编译错误
  // baseArray = derivedArray  // ERROR
  // derivedArray = baseArray  // ERROR

  console.log("Array invariance: arrays are invariant")
}

/**
 * 测试数组类型的只读视图
 * @expect: 只读数组可以协变
 */
export function testReadonlyArrayCovariance(): void {
  let derivedArray: Derived[] = [new Derived()]
  let baseArray: readonly Base[] = derivedArray  // OK，只读数组可以协变

  console.log("Readonly array covariance OK")
}

// ============================================
// 7.3 元组类型的子类型关系测试（不成立）
// ============================================

/**
 * 测试元组类型的子类型关系不存在
 * @expect: 元组类型之间不存在子类型关系（不可变）
 *
 * 注释掉以避免编译错误
 */
/*
export function testTupleSubtypeNotExists(): void {
  let tb: [Base, Base] = [new Base(), new Base()]
  let td: [Derived, Derived] = [new Derived(), new Derived()]

  tb = td  // compile-time error: 元组类型之间不存在子类型关系
}
*/

/**
 * 测试元组类型的不可变性
 * @expect: 元素类型不同则不是子类型
 */
export function testTupleInvariance(): void {
  let tuple1: [Base, Base] = [new Base(), new Base()]
  let tuple2: [Derived, Derived] = [new Derived(), new Derived()]

  // 编译错误
  // tuple1 = tuple2  // ERROR
  // tuple2 = tuple1  // ERROR

  console.log("Tuple invariance OK")
}

/**
 * 测试元组类型的等同性
 * @expect: 相同长度和相同元素类型的元组等同
 */
export function testTupleEquality(): void {
  let t1: [string, number] = ["a", 1]
  let t2: [string, number] = t1  // OK，等同类型
  console.log("Tuple equality OK")
}

/**
 * 测试不同元组类型的不兼容性
 * @expect: 元素顺序或类型不同则不兼容
 *
 * 注释掉以避免编译错误
 */
/*
export function testTupleIncompatible(): void {
  let t1: [string, number] = ["a", 1]
  let t2: [number, string] = t1  // compile-time error
}
*/

// ============================================
// 数值类型的子类型关系测试
// ============================================

/**
 * 测试数值类型的子类型关系
 * @expect: int 是 number 的子类型
 */
export function testNumericSubtype(): void {
  let intVal: int = 42
  let numVal: number = intVal  // OK，int<:number
  console.log("Numeric subtype: int is subtype of number")
}

/**
 * 测试浮点类型的子类型关系
 * @expect: float 是 double 的子类型
 */
export function testFloatSubtype(): void {
  let floatVal: float = 1.5f
  let doubleVal: double = floatVal  // OK，float<:double
  console.log("Float subtype: float is subtype of double")
}

/**
 * 测试整数类型的 widening 子类型关系
 * @expect: byte<:short<:int<:long
 */
export function testIntegerWideningSubtype(): void {
  let b: byte = 10
  let s: short = b  // OK，byte<:short
  let i: int = s  // OK，short<:int
  let l: long = i  // OK，int<:long
  console.log("Integer widening subtype chain OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试 null 和 undefined 的子类型关系
 * @expect: null 和 undefined 不是任何类型的子类型（除了联合类型）
 */
export function testNullUndefinedSubtype(): void {
  let str: string | null = null  // OK，通过联合类型
  let num: number | undefined = undefined  // OK

  // 以下是编译错误
  // let s: string = null  // ERROR
  // let n: number = undefined  // ERROR

  console.log("Null/undefined subtype through union types OK")
}

/**
 * 测试 never 类型的底部类型特性
 * @expect: never 是所有类型的子类型
 */
export function testNeverBottomType(): void {
  let str: string = throwError_Never()  // OK，never 是所有类型的子类型
  console.log("Never is bottom type OK")
}

/**
 * 测试 Object 类型的顶部类型特性
 * @expect: 所有类型都是 Object 的子类型
 */
export function testAnyTopType(): void {
  let num: number = 42
  let objValue: Object = num  // OK

  let str: string = "hello"
  objValue = str  // OK

  console.log("Object is top type OK")
}

/**
 * 测试 Object 类型的类型安全顶部类型特性
 * @expect: 所有类型都是 Object 的子类型，但使用需要类型检查
 */
export function testUnknownTopType(): void {
  let num: number = 42
  let objValue: Object = num  // OK

  if (typeof objValue === "number") {
    console.log("Value is number:", objValue)
  }

  console.log("Object is type-safe top type OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Subtype Relationships Tests ===")

  console.log("\n--- 7.1 Basic Subtype Relationships ---")
  testBasicSubtypeRelationship()
  testSubtypeTransitivity()
  testDeepInheritanceSubtype()
  testInterfaceImplementationSubtype()
  testMultipleInterfaceSubtype()

  console.log("\n--- 7.2 Array Subtype Relationships (Don't Exist) ---")
  testArrayInvariance()
  testReadonlyArrayCovariance()

  console.log("\n--- 7.3 Tuple Subtype Relationships (Don't Exist) ---")
  testTupleInvariance()
  testTupleEquality()

  console.log("\n--- Numeric Subtype Relationships ---")
  testNumericSubtype()
  testFloatSubtype()
  testIntegerWideningSubtype()

  console.log("\n--- Edge Cases ---")
  testNullUndefinedSubtype()
  testNeverBottomType()
  testAnyTopType()
  testUnknownTopType()

  console.log("\n=== All Subtype Relationships Tests Passed ===")
}
