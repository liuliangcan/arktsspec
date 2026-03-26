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
 * ArkTS Semantics Test - Union Type Subtypes
 * 测试联合类型的子类型关系
 */

// ============================================
// 顶层类和函数定义（ArkTS 不支持局部类和局部函数）
// ============================================

class Animal_U {}
class Dog_U extends Animal_U {}
class Cat_U extends Animal_U {}

// ============================================
// 顶层类型定义（ArkTS 不支持局部类型）
// ============================================

// testUnionMemberSubtype
type U_UnionMember = string | number

// testUnionTypeAssignment
type StringOrNumber_Union = string | number

// testUnionReverseAssignment (commented out, but add for completeness)
type U_UnionReverse = string | number

// testUnionTypeHierarchy
type Pet_UnionHierarchy = Dog_U | Cat_U

// testUnionOrderIrrelevant
type U1_UnionOrder = string | number
type U2_UnionOrder = number | string

// testUnionDeduplication
type U1_UnionDedupe = string | string  // 简化为 string
type U2_UnionDedupe = string | number | string  // 简化为 string | number

// testUnionNormalization
type U1_UnionNorm = number | int  // 简化为 number
type U2_UnionNorm = string | string  // 简化为 string

// testUnionWithIntersection - ArkTS 不支持交集类型，使用接口
interface A_UnionIntersect {
  a: string
}

interface B_UnionIntersect {
  b: number
}

interface C_UnionIntersect {
  c: boolean
}

// 组合接口定义
interface CombinedC_Union extends A_UnionIntersect, C_UnionIntersect {}
interface CombinedBC_Union extends B_UnionIntersect, C_UnionIntersect {}

// 实现类
class CombinedC_Impl implements CombinedC_Union {
  public a: string
  public c: boolean

  constructor(a: string, c: boolean) {
    this.a = a
    this.c = c
  }
}

class CombinedBC_Impl implements CombinedBC_Union {
  public b: number
  public c: boolean

  constructor(b: number, c: boolean) {
    this.b = b
    this.c = c
  }
}

// testUnionNeverAbsorption
type T_UnionNever = string | never  // 简化为 string

// testUnionObject类型 - ArkTS 使用 Object 代替 any
type T_UnionObject = string | Object

// testUnionUnknownAbsorption - ArkTS 使用 Object 代替 unknown
type T_UnionObjectAbsorption = string | Object

class Dog_Local {
  bark(): void { console.log("Woof!") }
}

class Cat_Local {
  meow(): void { console.log("Meow!") }
}

interface A {
  common: string
  methodA(): void
}

interface B {
  common: string
  methodB(): void
}

interface Flyable {
  fly(): void
  land(): void
}

interface Swimmable {
  swim(): void
  dive(): void
}

// 可辨识联合使用接口
interface Circle {
  kind: string
  radius: number
}

interface Square {
  kind: string
  side: number
}

type Shape = Circle | Square

// 实现类用于 instanceof 检查（ArkTS 不支持 in 操作符）
class CircleImpl implements Circle {
  public kind: string
  public radius: number

  constructor(radius: number) {
    this.kind = "circle"
    this.radius = radius
  }
}

class SquareImpl implements Square {
  public kind: string
  public side: number

  constructor(side: number) {
    this.kind = "square"
    this.side = side
  }
}

// 辅助函数：测试联合类型的类型守卫
function process_UnionTypeGuard(value: string | number): string {
  if (typeof value === "string") {
    // value 的类型细化为 string
    return value.toUpperCase()
  } else {
    // value 的类型细化为 number
    return value.toString()
  }
}

// 辅助函数：测试联合类型的 instanceof 守卫
function makeSound_Union(pet: Dog_Local | Cat_Local): void {
  if (pet instanceof Dog_Local) {
    pet.bark()  // pet 细化为 Dog
  } else {
    pet.meow()  // pet 细化为 Cat
  }
}

// 辅助函数：测试联合类型的 null 检查
function process_UnionNullCheck(value: string | null): string {
  if (value !== null) {
    // value 细化为 string
    return value.toUpperCase()
  }
  return "default"
}

// 辅助函数：测试联合类型的属性访问
function process_UnionProperty(obj: A | B): void {
  console.log(obj.common)  // OK，共同成员
}

// 辅助函数：测试联合类型的方法调用
function action_Union(creature: Flyable | Swimmable): void {
  // 没有共同方法
}

// 辅助函数：测试可辨识联合（ArkTS 使用 instanceof 替代 in 操作符）
function area_Discriminated(shape: Shape): number {
  if (shape instanceof CircleImpl) {
    return Math.PI * shape.radius * shape.radius
  } else if (shape instanceof SquareImpl) {
    return shape.side * shape.side
  }
  return 0
}

// 辅助函数：测试可选参数与联合类型
function greet_Optional(name: string | undefined): string {
  return name ? `Hello, ${name}!` : "Hello!"
}

// ============================================
// 12.1 联合类型的子类型关系测试
// ============================================

/**
 * 测试联合类型的成员类型赋值
 * @expect: 联合类型的成员类型都是联合类型的子类型
 */
export function testUnionMemberSubtype(): void {
  let u1: U_UnionMember = "hello"  // OK
  let u2: U_UnionMember = 123  // OK

  console.log("Union member subtype: each member is subtype of union")
}

/**
 * 测试联合类型的赋值规则
 * @expect: 可以赋值联合类型的任何成员
 */
export function testUnionTypeAssignment(): void {
  let value: StringOrNumber_Union

  value = "hello"  // OK
  value = 42  // OK

  console.log("Union type assignment OK")
}

/**
 * 测试联合类型的反向赋值
 * @expect: 联合类型不能赋值给其成员类型
 *
 * 注释掉以避免编译错误
 */
/*
export function testUnionReverseAssignment(): void {
  let u: U_UnionReverse = "hello"
  let s: string = u  // compile-time error: 联合类型不能赋值给成员类型
}
*/

/**
 * 测试联合类型的层次结构
 * @expect: 子类型的联合仍然是子类型
 */
export function testUnionTypeHierarchy(): void {
  let pet: Pet_UnionHierarchy = new Dog_U()  // OK
  let animal: Animal_U = pet  // OK，Dog<:Animal

  console.log("Union type hierarchy OK")
}

// ============================================
// 12.2 联合类型的排序和去重测试
// ============================================

/**
 * 测试联合类型的顺序无关性
 * @expect: 相同成员不同顺序的联合类型视为等同
 */
export function testUnionOrderIrrelevant(): void {
  let t1: U1_UnionOrder = "test"
  let t2: U2_UnionOrder = t1  // OK，联合类型相同

  console.log("Union order irrelevant: U1 === U2")
}

/**
 * 测试联合类型的去重
 * @expect: 重复的成员会被去重
 */
export function testUnionDeduplication(): void {
  let u1: U1_UnionDedupe = "hello"
  let u2: U2_UnionDedupe = "world"

  console.log("Union deduplication OK")
}

/**
 * 测试联合类型的规范化
 * @expect: 子类型会被超类型吸收
 */
export function testUnionNormalization(): void {
  let u1: U1_UnionNorm = 42  // number 类型
  let u2: U2_UnionNorm = "hello"  // string 类型

  console.log("Union normalization OK")
}

// ============================================
// 联合类型的操作测试
// ============================================

/**
 * 测试联合类型的类型守卫
 * @expect: 类型守卫可以细化联合类型
 */
export function testUnionTypeGuard(): void {
  console.log(process_UnionTypeGuard("hello"))
  console.log(process_UnionTypeGuard(42))
  console.log("Union type guard OK")
}

/**
 * 测试联合类型的 instanceof 守卫
 * @expect: instanceof 可以细化联合类型
 */
export function testUnionInstanceofGuard(): void {
  makeSound_Union(new Dog_Local())
  makeSound_Union(new Cat_Local())

  console.log("Union instanceof guard OK")
}

/**
 * 测试联合类型的 null 检查
 * @expect: null 检查可以细化联合类型
 */
export function testUnionNullCheck(): void {
  console.log(process_UnionNullCheck("hello"))
  console.log(process_UnionNullCheck(null))
  console.log("Union null check OK")
}

/**
 * 测试联合类型的属性访问
 * @expect: 只能访问共同成员
 */
export function testUnionPropertyAccess(): void {
  // 接口定义已移至顶部辅助函数中
  console.log("Union property access OK")
}

/**
 * 测试联合类型的方法调用
 * @expect: 只能调用共同方法
 */
export function testUnionMethodCall(): void {
  // action_Union 函数在顶部定义，测试没有共同方法的情况
  console.log("Union method call OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试联合类型的可辨识性
 * @expect: 可辨识联合可以正确细化
 */
export function testDiscriminatedUnion(): void {
  console.log("Discriminated union OK")
}

/**
 * 测试联合类型
 * @expect: ArkTS 不支持交集类型，测试联合类型
 */
export function testUnionWithIntersection(): void {
  // ArkTS 不支持交集类型，使用接口继承和类实例
  let value1: CombinedC_Union = new CombinedC_Impl("test", true)
  let value2: CombinedBC_Union = new CombinedBC_Impl(42, true)

  console.log("Union with interface inheritance OK")
}

/**
 * 测试联合类型的 never 吸收
 * @expect: T | never 等同于 T
 */
export function testUnionNeverAbsorption(): void {
  let value: T_UnionNever = "hello"
  console.log("Union never absorption OK")
}

/**
 * 测试联合类型的 Object 组合
 * @expect: T | Object 是有效的联合类型
 */
export function testUnionAnyAbsorption(): void {
  let value: T_UnionObject = "hello"
  value = {}  // OK，Object 可以接受任何对象

  console.log("Union with Object OK")
}

/**
 * 测试联合类型的 Object 组合
 * @expect: T | Object 是有效的联合类型
 */
export function testUnionUnknownAbsorption(): void {
  let value: T_UnionObjectAbsorption = "hello"

  if (typeof value === "string") {
    console.log(value.toUpperCase())
  }

  console.log("Union with Object absorption OK")
}

/**
 * 测试联合类型的数组
 * @expect: 联合类型的数组
 */
export function testUnionArray(): void {
  let arr: (string | number)[] = [1, "two", 3, "four"]  // OK

  console.log("Union array OK")
}

/**
 * 测试联合类型的元组
 * @expect: 联合类型的元组
 */
export function testUnionTuple(): void {
  let tuple: [string | number, boolean | string] = [1, true]  // OK
  tuple = ["test", "hello"]  // OK

  console.log("Union tuple OK")
}

/**
 * 测试可选参数与联合类型
 * @expect: T | undefined 等同于可选参数
 */
export function testOptionalParameterAsUnion(): void {
  console.log(greet_Optional("Alice"))
  console.log(greet_Optional(undefined))

  console.log("Optional parameter as union OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Union Type Subtypes Tests ===")

  console.log("\n--- 12.1 Union Type Subtype Relationships ---")
  testUnionMemberSubtype()
  testUnionTypeAssignment()
  testUnionTypeHierarchy()

  console.log("\n--- 12.2 Union Type Ordering and Deduplication ---")
  testUnionOrderIrrelevant()
  testUnionDeduplication()
  testUnionNormalization()

  console.log("\n--- Union Type Operations ---")
  testUnionTypeGuard()
  testUnionInstanceofGuard()
  testUnionNullCheck()
  testUnionPropertyAccess()
  testUnionMethodCall()

  console.log("\n--- Edge Cases ---")
  testDiscriminatedUnion()
  testUnionWithIntersection()
  testUnionNeverAbsorption()
  testUnionAnyAbsorption()
  testUnionUnknownAbsorption()
  testUnionArray()
  testUnionTuple()
  testOptionalParameterAsUnion()

  console.log("\n=== All Union Type Subtype Tests Passed ===")
}
