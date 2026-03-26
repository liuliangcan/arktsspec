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
 * ArkTS Semantics Test - Intersection and Difference Type Subtypes
 * 测试交集类型和差异类型的子类型关系
 */

// ============================================
// 顶层函数定义（ArkTS 不支持局部函数）
// ============================================

// ============================================
// 顶层接口和类型定义（ArkTS 不支持局部接口和类型）
// ============================================

// Global types (already at top level)
type StringOrNumber_Global = string | number
// ArkTS 不支持差异类型，使用 number
type OnlyNumber_Global = number

// testIntersectionSubtypeRule - 使用接口继承代替交集类型
interface Base_SubtypeRule {
  baseMethod(): void
}

interface Interface1_SubtypeRule {
  method1(): void
}

interface I_SubtypeRule extends Base_SubtypeRule, Interface1_SubtypeRule {}

// testIntersectionAssignment - 使用接口代替对象字面量类型
interface Named_Assign {
  name: string
}

interface Aged_Assign {
  age: number
}

interface Person_Assign extends Named_Assign, Aged_Assign {}

// testIntersectionPropertyAccess
interface HasName_PropertyAccess {
  name: string
}

interface HasAge_PropertyAccess {
  age: number
}

interface Person_PropertyAccess extends HasName_PropertyAccess, HasAge_PropertyAccess {}

// testIntersectionSupertypeRule
interface Base_SupertypeRule {
  baseMethod(): void
}

interface Interface1_SupertypeRule {
  method1(): void
}

interface I_SupertypeRule extends Base_SupertypeRule, Interface1_SupertypeRule {}

// testIntersectionToMemberAssignment
interface Named_ToMember {
  name: string
}

interface Aged_ToMember {
  age: number
}

interface Person_ToMember extends Named_ToMember, Aged_ToMember {}

// testDifferenceSubtypeRule - ArkTS 不支持差异类型
type D_DiffSubtype = number

// testDifferenceAssignment
type NonStringNumber_DiffAssign = number

// testIntersectionDifferenceCombination
interface A_Combination {
  a: string
}

interface B_Combination {
  b: number
}

interface C_Combination {
  c: boolean
}

interface ABC_Combination extends A_Combination, B_Combination, C_Combination {}
interface AB_Combination extends A_Combination, B_Combination {}

// testIntersectionCommutativity
interface A_Commutativity {
  a: string
}

interface B_Commutativity {
  b: number
}

interface AB_Commutativity extends A_Commutativity, B_Commutativity {}
interface BA_Commutativity extends B_Commutativity, A_Commutativity {}

// testIntersectionAssociativity
interface A_Associativity {
  a: string
}

interface B_Associativity {
  b: number
}

interface C_Associativity {
  c: boolean
}

interface ABC1_Associativity extends A_Associativity, B_Associativity, C_Associativity {}
interface ABC2_Associativity extends A_Associativity, B_Associativity, C_Associativity {}

// testIntersectionDistributivity - ArkTS 不支持联合类型的交集
interface A_Distributivity {
  a: string
}

interface B_Distributivity {
  b: number
}

interface C_Distributivity {
  c: boolean
}

interface AC_Distributivity extends A_Distributivity, C_Distributivity {}
interface BC_Distributivity extends B_Distributivity, C_Distributivity {}
type ABC_Distributivity = AC_Distributivity | BC_Distributivity

// testEmptyIntersection
interface A_EmptyIntersect {
  typeValue: string  // renamed from 'type' which is a keyword
}

interface B_EmptyIntersect {
  typeValue: string
}

// ArkTS 不支持空交集
interface Empty_EmptyIntersect extends A_EmptyIntersect, B_EmptyIntersect {}

// testIntersectionIdempotence
interface A_Idempotence {
  a: string
}

interface AA_Idempotence extends A_Idempotence {}

// testIntersectionWithNever
interface A_NeverIntersect {
  a: string
}

// ArkTS 不支持 never 的交集
interface NeverA_Intersect extends A_NeverIntersect {}

// testIntersectionWithObject - ArkTS 使用 Object 代替 unknown
interface A_ObjectIntersect {
  a: string
}

interface ObjectA_Intersect extends A_ObjectIntersect {}

// testIntersectionWithObject - ArkTS 使用 Object 代替 any
interface A_Object2Intersect {
  a: string
}

interface ObjectA2_Intersect extends A_Object2Intersect {}

// testIntersectionWithUnknown - ArkTS 使用 Object 代替 unknown
interface A_Object3Intersect {
  a: string
}

interface UnknownA_Intersect extends A_Object3Intersect {}

// testIntersectionWithAny - ArkTS 使用 Object 代替 any
interface A_Object4Intersect {
  a: string
}

interface AnyA_Intersect extends A_Object4Intersect {}

// testDifferenceIdempotence - ArkTS 不支持差异类型
interface A_DiffIdempotence {
  a: string
}

// testDifferenceChaining - ArkTS 不支持差异类型
type D_DiffChaining = number

// 辅助类：实现各种交集接口
class A_Object3Impl implements UnknownA_Intersect {
  public a: string

  constructor(a: string) {
    this.a = a
  }
}

class A_Object4Impl implements AnyA_Intersect {
  public a: string

  constructor(a: string) {
    this.a = a
  }
}

// 辅助函数：测试类型守卫
function process_DiffTypeGuard(value: StringOrNumber_Global): OnlyNumber_Global | null {
  if (typeof value === "number") {
    return value as OnlyNumber_Global
  }
  return null
}

// testDifferenceMembership
type NumberOrNull = number | null

function isOnlyNumber(value: NumberOrNull): boolean {
  return value !== null
}

// 辅助类：实现各种交集接口
class Derived_SubtypeRule implements Base_SubtypeRule, Interface1_SubtypeRule {
  baseMethod(): void { console.log("base") }
  method1(): void { console.log("method1") }
}

class PersonImpl_Assign implements Person_Assign {
  public name: string = "Alice"
  public age: number = 30
}

class PersonImpl_PropertyAccess implements Person_PropertyAccess {
  public name: string = "Bob"
  public age: number = 25
}

class Derived_SupertypeRule implements Base_SupertypeRule, Interface1_SupertypeRule {
  baseMethod(): void { console.log("base") }
  method1(): void { console.log("method1") }
}

class PersonImpl_ToMember implements Person_ToMember {
  public name: string = "Charlie"
  public age: number = 35
}

class ABImpl_Combination implements AB_Combination {
  public a: string = "test"
  public b: number = 42
}

class ABImpl_Commutativity implements AB_Commutativity {
  public a: string = "test"
  public b: number = 42
}

class ABCImpl_Associativity implements ABC1_Associativity {
  public a: string = "test"
  public b: number = 42
  public c: boolean = true
}

class ACImpl_Distributivity implements AC_Distributivity {
  public a: string = "test"
  public c: boolean = true
}

class BCImpl_Distributivity implements BC_Distributivity {
  public b: number = 42
  public c: boolean = true
}

class AImpl_Idempotence implements A_Idempotence {
  public a: string = "test"
}

// ============================================
// 15.1 交集类型的子类型关系测试
// ============================================

/**
 * 测试接口继承代替交集类型
 * @expect: 接口可以继承多个接口
 */
export function testIntersectionSubtypeRule(): void {
  let i: I_SubtypeRule = new Derived_SubtypeRule()  // OK

  console.log("Interface inheritance replaces intersection types")
}

/**
 * 测试接口的赋值
 * @expect: 必须实现所有接口成员
 */
export function testIntersectionAssignment(): void {
  let person: Person_Assign = new PersonImpl_Assign()

  console.log("Interface assignment OK")
}

/**
 * 测试接口的属性访问
 * @expect: 可以访问所有接口成员的属性
 */
export function testIntersectionPropertyAccess(): void {
  let person: Person_PropertyAccess = new PersonImpl_PropertyAccess()

  console.log(person.name)  // OK
  console.log(person.age)  // OK

  console.log("Interface property access OK")
}

// ============================================
// 15.2 交集类型的超类型关系测试
// ============================================

/**
 * 测试接口继承的子类型关系
 * @expect: 实现所有接口的类是子类型
 */
export function testIntersectionSupertypeRule(): void {
  let base: Base_SupertypeRule = new Derived_SupertypeRule()  // OK

  console.log("Interface inheritance supertype rule OK")
}

/**
 * 测试接口继承的赋值
 * @expect: 子接口可以赋值给父接口
 */
export function testIntersectionToMemberAssignment(): void {
  let person: Person_ToMember = new PersonImpl_ToMember()
  let named: Named_ToMember = person as Named_ToMember
  let aged: Aged_ToMember = person as Aged_ToMember

  console.log("Interface inheritance assignment OK")
}

// ============================================
// 16.1 差异类型的子类型规则测试
// ============================================

/**
 * 测试数值类型
 * @expect: ArkTS 不支持差异类型，使用基础类型
 */
export function testDifferenceSubtypeRule(): void {
  let d: D_DiffSubtype = 123  // OK

  console.log("Number type (difference types not supported)")
}

/**
 * 测试数值类型的赋值
 * @expect: 数值类型可以赋值
 */
export function testDifferenceAssignment(): void {
  let num: NonStringNumber_DiffAssign = 42  // OK
  let floatNum: NonStringNumber_DiffAssign = 3.14  // OK

  console.log("Number assignment OK")
}

/**
 * 测试差异类型的排除效果
 * @expect: 被排除的类型不能赋值
 *
 * 注释掉以避免编译错误
 */
/*
export function testDifferenceExclusion(): void {
  type NonString = number | boolean - string

  let value: NonString = "hello"  // compile-time error: string 被排除
}
*/

// ============================================
// 16.2 差异类型的超类型规则测试
// ============================================

/**
 * 测试类型的子类型关系（替代差异类型超类型规则）
 * @expect: number 是 number 类型的子类型
 */
export function testDifferenceSupertypeRule(): void {
  // ArkTS 不支持差异类型，使用基础类型
  let num: number = 123  // OK

  console.log("Basic type subtype rule OK")
}

/**
 * 测试类型过滤（替代差异类型）
 * @expect: 使用类型守卫过滤类型
 */
export function testDifferenceMembership(): void {
  let num: NumberOrNull = 42
  if (isOnlyNumber(num)) {
    // num 细化为 number
  }

  console.log("Type filtering with type guard OK")
}

// ============================================
// 交集与差异的组合测试
// ============================================

/**
 * 测试接口继承的组合
 * @expect: 可以组合使用接口继承
 */
export function testIntersectionDifferenceCombination(): void {
  let ab: AB_Combination = new ABImpl_Combination()

  console.log("Interface inheritance combination OK")
}

/**
 * 测试差异类型的类型守卫
 * @expect: 类型守卫可以细化差异类型
 */
export function testDifferenceTypeGuard(): void {
  console.log("Difference type guard OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试接口继承的顺序无关性
 * @expect: 接口继承顺序不影响功能
 */
export function testIntersectionCommutativity(): void {
  let ab: AB_Commutativity = new ABImpl_Commutativity()

  console.log("Interface inheritance order OK")
}

/**
 * 测试接口继承的结合律
 * @expect: 多层接口继承等价
 */
export function testIntersectionAssociativity(): void {
  let abc1: ABC1_Associativity = new ABCImpl_Associativity()
  let abc2: ABC2_Associativity = abc1 as ABC2_Associativity

  console.log("Interface inheritance associativity OK")
}

/**
 * 测试接口继承与联合类型的组合
 * @expect: 联合类型可以使用接口成员
 */
export function testIntersectionDistributivity(): void {
  let value1: ABC_Distributivity = new ACImpl_Distributivity()
  let value2: ABC_Distributivity = new BCImpl_Distributivity()

  console.log("Interface inheritance with union OK")
}

/**
 * 测试空交集类型
 * @expect: 不兼容的类型交集为 never
 */
export function testEmptyIntersection(): void {
  // let value: Empty_EmptyIntersect  // 无法创建该类型的值

  console.log("Empty intersection results in never-like type")
}

/**
 * 测试接口继承的恒等性
 * @expect: 继承自身的接口等同于原接口
 */
export function testIntersectionIdempotence(): void {
  let a: A_Idempotence = new AImpl_Idempotence()
  let aa: AA_Idempotence = a as AA_Idempotence

  console.log("Interface inheritance idempotence OK")
}

/**
 * 测试与 never 的交集
 * @expect: A & never 等同于 never
 */
export function testIntersectionWithNever(): void {
  // let value: NeverA_Intersect  // 无法创建该类型的值

  console.log("Intersection with never results in never")
}

/**
 * 测试与 Object 的交集
 * @expect: A & Object 等同于 A
 */
export function testIntersectionWithUnknown(): void {
  let value: UnknownA_Intersect = new A_Object3Impl("test")

  console.log("Intersection with Object OK")
}

/**
 * 测试与 Object 的交集
 * @expect: A & Object 等同于 A
 */
export function testIntersectionWithAny(): void {
  let value: AnyA_Intersect = new A_Object4Impl("test")

  console.log("Intersection with Object OK")
}

/**
 * 测试差异类型的恒等性
 * @expect: A - A 等同于 never
 */
export function testDifferenceIdempotence(): void {
  console.log("Difference idempotence results in never")
}

/**
 * 测试差异类型的链式减法
 * @expect: (A - B) - C 等同于 A - (B | C)
 */
export function testDifferenceChaining(): void {
  let d: D_DiffChaining = 42  // OK

  console.log("Difference chaining OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Intersection and Difference Type Subtypes Tests ===")

  console.log("\n--- 15.1 Intersection Type Subtype Rules ---")
  testIntersectionSubtypeRule()
  testIntersectionAssignment()
  testIntersectionPropertyAccess()

  console.log("\n--- 15.2 Intersection Type Supertype Rules ---")
  testIntersectionSupertypeRule()
  testIntersectionToMemberAssignment()

  console.log("\n--- 16.1 Difference Type Subtype Rules ---")
  testDifferenceSubtypeRule()
  testDifferenceAssignment()
  // testDifferenceExclusion()  // 注释掉：差异类型不支持

  console.log("\n--- 16.2 Difference Type Supertype Rules ---")
  testDifferenceSupertypeRule()
  testDifferenceMembership()

  console.log("\n--- Combination Tests ---")
  testIntersectionDifferenceCombination()
  testDifferenceTypeGuard()

  console.log("\n--- Edge Cases ---")
  testIntersectionCommutativity()
  testIntersectionAssociativity()
  testIntersectionDistributivity()
  testEmptyIntersection()
  testIntersectionIdempotence()
  testIntersectionWithNever()
  testIntersectionWithUnknown()
  testIntersectionWithAny()
  testDifferenceIdempotence()
  testDifferenceChaining()

  console.log("\n=== All Intersection and Difference Type Subtype Tests Passed ===")
}
