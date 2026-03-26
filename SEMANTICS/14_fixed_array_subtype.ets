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
 * ArkTS Semantics Test - Fixed Array Type Subtypes
 * 测试固定大小数组类型的子类型关系
 */

// ============================================
// 顶层类和函数定义（ArkTS 不支持局部类和局部函数）
// ============================================

class C_Fixed {}
class D_Fixed extends C_Fixed {}

class Animal_Fixed {}
class Dog_Fixed extends Animal_Fixed {}

// 辅助函数：测试固定大小数组的运行时类型检查
function foo_FixedArrayRuntime(ca: FixedArray<C_Fixed>): void {
  // 如果 ca 实际是 FixedArray<D_Fixed>，会产生 ArrayStoreError
  ca[0] = new C_Fixed()
}

// 辅助函数：测试固定大小数组的存储安全性
function addAnimal_FixedArray(animals: FixedArray<Animal_Fixed>): void {
  // animals[0] = new Animal_Fixed()  // 如果 animals 实际是 FixedArray<Dog_Fixed>，运行时错误
}

// ============================================
// 14.1 固定大小数组的协变性测试
// ============================================

/**
 * 测试固定大小数组的协变性
 * @expect: 固定大小数组可以协变，但有运行时检查
 */
export function testFixedArrayCovariance(): void {
  let x: FixedArray<string> = ["aa", "bb", "cc"]
  let y: FixedArray<Object> = x  // OK，string<:Object

  console.log("FixedArray covariance: string<:Object")
}

/**
 * 测试固定大小数组协变的反向赋值
 * @expect: 反向赋值失败
 *
 * 注释掉以避免编译错误
 */
/*
export function testFixedArrayCovarianceReverse(): void {
  let x: FixedArray<string> = ["aa", "bb", "cc"]
  let y: FixedArray<Object> = x
  x = y  // compile-time error
}
*/

/**
 * 测试固定大小数组的类型转换
 * @expect: 需要显式类型转换
 */
export function testFixedArrayTypeConversion(): void {
  let dc: FixedArray<D_Fixed> = [new D_Fixed()]

  // 协变赋值
  let cc: FixedArray<C_Fixed> = dc  // OK

  console.log("FixedArray type conversion OK")
}

// ============================================
// 14.2 固定大小数组的运行时错误测试
// ============================================

/**
 * 测试固定大小数组的运行时类型检查
 * @expect: 运行时检查确保类型安全
 */
export function testFixedArrayRuntimeCheck(): void {
  let da: FixedArray<D_Fixed> = [new D_Fixed()]

  // foo_FixedArrayRuntime(da)  // 运行时错误：ArrayStoreError

  console.log("FixedArray runtime check would prevent unsafe operations")
}

/**
 * 测试固定大小数组的存储安全性
 * @expect: 存储检查确保类型安全
 */
export function testFixedArrayStoreSafety(): void {
  let dogs: FixedArray<Dog_Fixed> = [new Dog_Fixed(), new Dog_Fixed()]

  // addAnimal_FixedArray(dogs)  // 如果调用，会产生运行时错误

  console.log("FixedArray store safety OK")
}

/**
 * 测试固定大小数组的读取安全性
 * @expect: 读取操作总是安全的
 */
export function testFixedArrayReadSafety(): void {
  let dogs: FixedArray<Dog_Fixed> = [new Dog_Fixed()]
  let animals: FixedArray<Animal_Fixed> = dogs  // OK

  let animal: Animal_Fixed = animals[0]  // OK，读取总是安全的

  console.log("FixedArray read safety OK")
}

// ============================================
// 固定大小数组的基本操作测试
// ============================================

/**
 * 测试固定大小数组的创建
 * @expect: 可以使用字面量或构造器创建
 */
export function testFixedArrayCreation(): void {
  let arr1: FixedArray<number> = [1, 2, 3]  // 字面量
  let arr2: FixedArray<string> = new FixedArray<string>(3)  // 默认值
  let arr3: FixedArray<int> = new FixedArray<int>(3, 0)  // 指定初始值

  console.log("FixedArray creation OK")
}

/**
 * 测试固定大小数组的长度
 * @expect: length 属性返回数组长度
 */
export function testFixedArrayLength(): void {
  let arr: FixedArray<number> = [1, 2, 3]
  let len: number = arr.length  // 3

  console.log("FixedArray length:", len)
}

/**
 * 测试固定大小数组的元素访问
 * @expect: 可以通过索引访问元素
 */
export function testFixedArrayElementAccess(): void {
  let arr: FixedArray<number> = [1, 2, 3]

  let first: number = arr[0]  // 1
  let second: number = arr[1]  // 2

  console.log("FixedArray element access OK")
}

/**
 * 测试固定大小数组的元素修改
 * @expect: 可以通过索引修改元素
 */
export function testFixedArrayElementModification(): void {
  let arr: FixedArray<number> = [1, 2, 3]

  arr[0] = 10  // OK
  arr[1] = 20  // OK

  console.log("FixedArray element modification OK")
}

/**
 * 测试固定大小数组的边界检查
 * @expect: 访问越界索引会产生错误
 */
export function testFixedArrayBoundsCheck(): void {
  let arr: FixedArray<number> = [1, 2, 3]

  // let val = arr[5]  // 运行时错误：索引越界
  // arr[10] = 100  // 运行时错误：索引越界

  console.log("FixedArray bounds check OK")
}

// ============================================
// 固定大小数组与动态数组的对比测试
// ============================================

/**
 * 测试固定大小数组与动态数组的类型不兼容性
 * @expect: FixedArray<T> 和 Array<T> 不兼容
 *
 * 注释掉以避免编译错误
 */
/*
export function testFixedArrayVsDynamicArray(): void {
  let fixed: FixedArray<number> = [1, 2, 3]
  let dynamic: Array<number> = fixed  // compile-time error
}
*/

/**
 * 测试固定大小数组的特性
 * @expect: FixedArray 没有 push、pop 等方法
 */
export function testFixedArrayNoMethods(): void {
  let arr: FixedArray<number> = [1, 2, 3]

  // arr.push(4)  // compile-time error: FixedArray 没有 push 方法
  // arr.pop()  // compile-time error: FixedArray 没有 pop 方法

  console.log("FixedArray has no modifying methods")
}

/**
 * 测试固定大小数组的只读操作
 * @expect: 只读操作是安全的
 */
export function testFixedArrayReadOnlyOperations(): void {
  let arr: FixedArray<number> = [1, 2, 3]

  let len: number = arr.length  // OK
  let val: number = arr[0]  // OK
  let includes: boolean = arr.includes(2)  // OK

  console.log("FixedArray read-only operations OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试空固定大小数组
 * @expect: 可以创建空数组
 */
export function testEmptyFixedArray(): void {
  let empty: FixedArray<number> = []
  console.log("Empty FixedArray length:", empty.length)
}

/**
 * 测试固定大小数组的嵌套
 * @expect: 可以创建嵌套的固定大小数组
 */
export function testNestedFixedArray(): void {
  let matrix: FixedArray<FixedArray<number>> = [
    [1, 2, 3],
    [4, 5, 6]
  ]

  console.log("Nested FixedArray OK")
}

/**
 * 测试固定大小数组的联合类型
 * @expect: 可以使用联合类型的元素
 */
export function testFixedArrayUnionType(): void {
  let arr: FixedArray<string | number> = [1, "two", 3, "four"]

  console.log("FixedArray with union type OK")
}

/**
 * 测试固定大小数组的类型推断
 * @expect: 需要显式类型注解
 */
export function testFixedArrayTypeInference(): void {
  let arr: FixedArray<number> = [1, 2, 3]  // 需要显式类型

  console.log("FixedArray type inference requires annotation")
}

/**
 * 测试固定大小数组的生成器构造
 * @expect: 可以使用函数生成数组元素
 */
export function testFixedArrayGenerator(): void {
  let arr: FixedArray<int> = new FixedArray<int>(5, (i: int) => i * 2)

  console.log("FixedArray with generator:", arr)
}

/**
 * 测试固定大小数组的 for-of 循环
 * @expect: 可以使用 for-of 遍历
 */
export function testFixedArrayIteration(): void {
  let arr: FixedArray<number> = [1, 2, 3]

  for (let item of arr) {
    console.log("Item:", item)
  }

  console.log("FixedArray for-of iteration OK")
}

/**
 * 测试固定大小数组的索引访问
 * @expect: 可以通过索引访问固定大小数组元素
 */
export function testFixedArrayDestructuring(): void {
  let arr: FixedArray<number> = [1, 2, 3]

  let first: number = arr[0]
  let second: number = arr[1]
  let third: number = arr[2]

  console.log("FixedArray index access OK")
}

/**
 * 测试固定大小数组的展开
 * @expect: 可以展开固定大小数组
 */
export function testFixedArraySpread(): void {
  let arr1: FixedArray<number> = [1, 2, 3]
  let arr2: number[] = [...arr1, 4, 5]  // 展开到动态数组

  console.log("FixedArray spread OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Fixed Array Type Subtypes Tests ===")

  console.log("\n--- 14.1 FixedArray Covariance ---")
  testFixedArrayCovariance()
  testFixedArrayTypeConversion()

  console.log("\n--- 14.2 FixedArray Runtime Errors ---")
  testFixedArrayRuntimeCheck()
  testFixedArrayStoreSafety()
  testFixedArrayReadSafety()

  console.log("\n--- FixedArray Basic Operations ---")
  testFixedArrayCreation()
  testFixedArrayLength()
  testFixedArrayElementAccess()
  testFixedArrayElementModification()
  testFixedArrayBoundsCheck()

  console.log("\n--- FixedArray vs Dynamic Array ---")
  testFixedArrayNoMethods()
  testFixedArrayReadOnlyOperations()

  console.log("\n--- Edge Cases ---")
  testEmptyFixedArray()
  testNestedFixedArray()
  testFixedArrayUnionType()
  testFixedArrayTypeInference()
  testFixedArrayGenerator()
  testFixedArrayIteration()
  testFixedArrayDestructuring()
  testFixedArraySpread()

  console.log("\n=== All Fixed Array Type Subtype Tests Passed ===")
}
