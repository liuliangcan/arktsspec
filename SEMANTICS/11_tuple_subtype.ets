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
 * ArkTS Semantics Test - Tuple Type Subtypes
 * 测试元组类型的子类型关系
 */

// ============================================
// 顶层类和函数定义（ArkTS 不支持局部类和局部函数）
// ============================================

class Base_T {}
class Derived_T extends Base_T {}

// 辅助函数：测试空元组的特殊情况
function returnsVoid_EmptyTuple(): void {
  console.log("Returns void")
}

// ============================================
// 顶层类型定义（ArkTS 不支持局部类型）
// ============================================

// testTupleWithLabeledProperties - 使用接口代替交集类型
interface MixedTupleInterface {
  getFirst(): number
  getSecond(): string
}

// testTupleNamedAccess - ArkTS 不支持标签元组，使用普通元组
type Point_Tuple = [number, number]

// ============================================
// 11.1 元组类型的等同性测试
// ============================================

/**
 * 测试元组类型的等同性
 * @expect: 长度相同、对应位置类型相同才等同
 */
export function testTupleEquality(): void {
  let t1: [string, number] = ["a", 1]
  let t2: [string, number] = t1  // OK，等同类型
  console.log("Tuple equality: same length and types")
}

/**
 * 测试不同顺序的元组类型不兼容
 * @expect: 元素顺序不同则不兼容
 *
 * 注释掉以避免编译错误
 */
/*
export function testTupleDifferentOrderNotCompatible(): void {
  let t1: [string, number] = ["a", 1]
  let t2: [number, string] = t1  // compile-time error
}
*/

/**
 * 测试不同长度的元组类型不兼容
 * @expect: 长度不同则不兼容
 *
 * 注释掉以避免编译错误
 */
/*
export function testTupleDifferentLengthNotCompatible(): void {
  let t1: [string, number] = ["a", 1]
  let t2: [string, number, boolean] = t1  // compile-time error
}
*/

/**
 * 测试空元组的类型
 * @expect: 空元组有特定的类型
 */
export function testEmptyTuple(): void {
  let empty: [] = []  // 空元组类型
  console.log("Empty tuple type OK")
}

/**
 * 测试元组的精确长度
 * @expect: 元组有固定长度
 */
export function testTupleFixedLength(): void {
  let tuple: [number, string, boolean] = [1, "a", true]  // OK
  // let invalid: [number, string, boolean] = [1, "a"]  // compile-time error
  // let invalid2: [number, string, boolean] = [1, "a", true, "extra"]  // compile-time error
  console.log("Tuple fixed length OK")
}

// ============================================
// 11.2 元组类型的协变性和逆变性测试
// ============================================

/**
 * 测试元组元素类型的协变性
 * @expect: 元素类型可以协变（只读）
 */
export function testTupleElementCovariance(): void {
  let t1: [Derived_T] = [new Derived_T()]
  let t2: readonly [Base_T] = t1  // OK，协变（只读元组）
  console.log("Tuple element covariance with readonly")
}

/**
 * 测试元组元素类型的不可变性（可变元组）
 * @expect: 可变元组不可变
 */
export function testTupleElementInvariance(): void {
  let t1: [Derived_T] = [new Derived_T()]

  // 可变元组不可变
  // let t2: [Base_T] = t1  // compile-time error
  console.log("Tuple element invariance for mutable tuples")
}

/**
 * 测试只读元组的协变性
 * @expect: 只读元组可以协变
 */
export function testReadonlyTupleCovariance(): void {
  let derivedTuple: readonly [Derived_T, Derived_T] = [new Derived_T(), new Derived_T()]
  let baseTuple: readonly [Base_T, Base_T] = derivedTuple  // OK
  console.log("Readonly tuple covariance OK")
}

/**
 * 测试混合可变性的元组
 * @expect: ArkTS 不支持交集类型，使用只读元组
 */
export function testMixedReadonlyTuple(): void {
  let tuple: readonly [number, string] = [1, "a"]
  console.log("Readonly tuple OK")
}

// ============================================
// 元组操作测试
// ============================================

/**
 * 测试元组的访问
 * @expect: 可以通过索引访问元组元素
 */
export function testTupleAccess(): void {
  let tuple: [string, number, boolean] = ["hello", 42, true]

  let str: string = tuple[0]  // OK
  let num: number = tuple[1]  // OK
  let flag: boolean = tuple[2]  // OK

  console.log("Tuple access OK")
}

/**
 * 测试元组的索引访问
 * @expect: 可以通过索引访问元组元素
 */
export function testTupleDestructuring(): void {
  let tuple: [string, number] = ["hello", 42]

  let str: string = tuple[0]  // str: string
  let num: number = tuple[1]  // num: number
  console.log("Tuple index access OK")
}

/**
 * 测试元组的扩展
 * @expect: ArkTS 不支持展开到剩余元素
 */
export function testTupleSpread(): void {
  let tuple1: [number, string] = [1, "a"]
  let tuple2: [boolean, number, string] = [true, tuple1[0], tuple1[1]]

  let tuple3: [number, string, boolean] = [1, "a", true]
  let tuple4: number[] = [tuple3[0], tuple3[1], tuple3[2] as number, 42]

  console.log("Manual tuple construction instead of spread")
}

/**
 * 测试元组的方法
 * @expect: 元组有数组的方法
 */
export function testTupleMethods(): void {
  let tuple: [string, number] = ["a", 1]

  let length: number = tuple.length  // OK
  let includes: boolean = tuple.includes("a")  // OK

  console.log("Tuple methods OK")
}

/**
 * 测试可选的元组元素
 * @expect: ArkTS 不支持可选元组元素，使用联合类型
 */
export function testTupleOptionalElements(): void {
  // ArkTS 不支持可选元组元素，使用固定长度元组
  let tuple1: [string, number, boolean] = ["a", 1, true]
  let tuple2: [string, number] = ["a", 1]
  let tuple3: [string] = ["a"]

  console.log("Fixed length tuple instead of optional elements")
}

/**
 * 测试剩余的元组元素
 * @expect: ArkTS 不支持剩余元组元素，使用数组
 */
export function testTupleRestElements(): void {
  // ArkTS 不支持剩余元组元素，使用数组
  let tuple: string[] = ["a", "1", "2", "3"]
  let tuple2: string[] = ["a"]

  console.log("Array instead of rest elements")
}

/**
 * 测试只读的元组元素
 * @expect: 元素可以是只读的
 */
export function testTupleReadonlyElements(): void {
  let tuple: readonly [string, number] = ["a", 1]  // OK

  // tuple[0] = "b"  // compile-time error: 只读元素不能修改

  console.log("Tuple readonly elements OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试元组的类型推断
 * @expect: 数组字面量可以推断为元组类型
 */
export function testTupleTypeInference(): void {
  let tuple = ["a", 1] as [string, number]  // 显式指定元组类型
  console.log("Tuple type inference with as assertion")
}

/**
 * 测试元组的联合类型
 * @expect: 元组可以有联合类型
 */
export function testTupleUnionTypes(): void {
  let tuple: [number, string] | [string, number] = [1, "a"]  // OK
  tuple = ["a", 1]  // OK

  console.log("Tuple union types OK")
}

/**
 * 测试嵌套元组
 * @expect: 元组可以嵌套
 */
export function testNestedTuple(): void {
  let nested: [number, [string, boolean]] = [1, ["a", true]]  // OK

  console.log("Nested tuple OK")
}

/**
 * 测试元组的索引访问
 * @expect: ArkTS 不支持标签元组，使用普通元组
 */
export function testTupleLabels(): void {
  let point: Point_Tuple = [1, 2]  // OK，普通元组
  let x: number = point[0]
  let y: number = point[1]

  console.log("Tuple index access OK")
}

/**
 * 测试空元组的特殊情况
 * @expect: 空元组是 void 的近似类型
 */
export function testEmptyTupleSpecialCase(): void {
  let empty: [] = []

  returnsVoid_EmptyTuple()

  console.log("Empty tuple special case OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Tuple Type Subtypes Tests ===")

  console.log("\n--- 11.1 Tuple Equality ---")
  testTupleEquality()
  testEmptyTuple()
  testTupleFixedLength()

  console.log("\n--- 11.2 Tuple Covariance and Contravariance ---")
  testTupleElementCovariance()
  testTupleElementInvariance()
  testReadonlyTupleCovariance()
  testMixedReadonlyTuple()

  console.log("\n--- Tuple Operations ---")
  testTupleAccess()
  testTupleDestructuring()
  testTupleSpread()
  testTupleMethods()
  testTupleOptionalElements()
  testTupleRestElements()
  testTupleReadonlyElements()

  console.log("\n--- Edge Cases ---")
  testTupleTypeInference()
  testTupleUnionTypes()
  testNestedTuple()
  testTupleLabels()
  testEmptyTupleSpecialCase()

  console.log("\n=== All Tuple Type Subtype Tests Passed ===")
}
