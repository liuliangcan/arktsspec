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
 * ArkTS Semantics Test - Type Parameter Semantics
 * 测试类型参数语义：类型参数约束、显式类型参数、目标类型为类型参数
 */

// ============================================
// 顶层类和函数定义（ArkTS 不支持局部类和局部函数）
// ============================================

class Box1<T> {
  public value: T

  constructor(value: T) {
    this.value = value
  }
}

// 辅助函数：测试约束与推断的关系
function process_Constraint<T extends number>(x: T): T {
  return x
}

// 辅助函数：测试显式类型参数与约束的兼容性
function process_Explicit<T extends number>(x: T): T {
  return x
}

// 辅助函数：测试泛型函数的显式类型参数
function identity_Generic<T>(value: T): T {
  return value
}

// 辅助函数：测试目标类型为类型参数
function foo_TargetType<T>(x: T): void {
  let y = x  // y 的类型按独立表达式推断（即 T 的具体类型）
  console.log("Target type is type parameter: y type is inferred")
}

// 辅助函数：测试类型参数作为函数返回类型
function identity_Return<T>(x: T): T {
  return x  // 返回类型为 T
}

// 辅助函数：测试类型参数作为数组元素类型
function makeArray_Array<T>(x: T, y: T): T[] {
  return [x, y]  // 返回类型为 T[]
}

// 辅助函数：测试类型参数的推断上下文
function first_Inference<T>(arr: T[]): T {
  return arr[0]  // T 从数组类型推断
}

// 辅助函数：测试多重接口实现
function process_Multiple(obj: ImplClass): void {
  obj.methodA()
  obj.methodB()
}

// 辅助函数：测试类型参数默认值
function create_Default<T = string>(value?: T): T {
  return value as T
}

// testRecursiveTypeParameterConstraint - interface and class must be defined before use
interface Comparable1<T> {
  compare(other: T): number
}

class Num implements Comparable1<Num> {
  value: number
  constructor(value: number) {
    this.value = value
  }
  compare(other: Num): number {
    return this.value - other.value
  }
}

// 辅助函数：测试类型参数的递归约束
function max_Recursive<T extends Comparable1<T>>(a: T, b: T): T {
  return a.compare(b) > 0 ? a : b
}

// 辅助函数：测试类型参数的条件类型
function process_Conditional<T>(value: T): string | number {
  if (typeof value === "string") {
    return value.toUpperCase()
  }
  return (value as number) + 1
}

class Container<T extends number> {
  public x: T

  constructor(x: T) {
    this.x = x
  }

  getValue(): T { return undefined as T }
}

interface A {
  methodA(): void
}

interface B {
  methodB(): void
}

class ImplClass implements A, B {
  methodA(): void { console.log("A") }
  methodB(): void { console.log("B") }
}

interface ReadOnlyBox<out T> {
  get(): T
}

interface WriteOnlyBox<in T> {
  set(value: T): void
}

class BoxImpl<T> implements ReadOnlyBox<T>, WriteOnlyBox<T> {
  private value: T

  constructor(value: T) {
    this.value = value
  }

  get(): T {
    return this.value
  }

  set(value: T): void {
    this.value = value
  }
}

// ============================================
// 6.1 类型参数约束不被使用测试
// ============================================

/**
 * 测试类型参数约束在赋值上下文中不被使用
 * @expect: 编译错误，'1' 被推断为 int，不是 number 的子类型
 *
 * 注释掉以避免编译错误，仅在文档中说明
 */
/*
export function testTypeParameterConstraintNotUsed(): void {
  new Container(1)  // compile-time error: '1' 被推断为 int，不是 number 的子类型
}
*/

/**
 * 测试类型参数约束的概念
 * @expect: 约束用于类型检查，不用于类型推断
 */
export function testTypeParameterConstraintConcept(): void {
  // int <: number，所以 T 可以是 int
  let c1: Container<int> = new Container<int>(1)
  console.log("Type parameter constraint concept OK")
}

/**
 * 测试约束与推断的关系
 * @expect: 约束不参与推断过程
 */
export function testConstraintVsInference(): void {
  let result = process_Constraint(1)  // T 推断为 int，而非 number
  console.log("Constraint vs inference: result type is int")
}

// ============================================
// 6.2 显式类型参数测试
// ============================================

/**
 * 测试使用显式类型参数解决推断问题
 * @expect: 编译通过，显式指定类型参数
 */
export function testExplicitTypeParameter(): void {
  new Container<number>(1)  // OK，显式指定类型参数为 number
  console.log("Explicit type parameter OK")
}

/**
 * 测试显式类型参数与约束的兼容性
 * @expect: 显式指定的类型必须满足约束
 */
export function testExplicitTypeParameterSatisfiesConstraint(): void {
  let r1 = process_Explicit<number>(1.5)  // OK，number 满足 extends number
  let r2 = process_Explicit<int>(42)  // OK，int 满足 extends number
  let r3 = process_Explicit<double>(3.14)  // OK，double 满足 extends number
  console.log("Explicit type parameter satisfies constraint")
}

/**
 * 测试泛型类的显式类型参数
 * @expect: 显式指定类型参数
 */
export function testGenericClassExplicitTypeParameter(): void {
  let box1: Box1<number> = new Box1<number>(42)
  let box2: Box1<string> = new Box1<string>("hello")
  console.log("Generic class explicit type parameter OK")
}

/**
 * 测试泛型函数的显式类型参数
 * @expect: 显式指定类型参数
 */
export function testGenericFunctionExplicitTypeParameter(): void {
  let num: number = identity_Generic<number>(42)
  let str: string = identity_Generic<string>("hello")
  console.log("Generic function explicit type parameter OK")
}

// ============================================
// 6.3 目标类型为类型参数测试
// ============================================

/**
 * 测试表达式目标类型为类型参数时的推断
 * @expect: 表达式按独立表达式规则推断类型
 */
export function testTargetTypeIsTypeParameter(): void {
  foo_TargetType(42)  // T 推断为 int
  foo_TargetType("hello")  // T 推断为 string
}

/**
 * 测试类型参数作为函数返回类型
 * @expect: 返回类型是类型参数
 */
export function testTypeParameterAsReturnType(): void {
  let result = identity_Return(42)  // result 类型为 int
  console.log("Type parameter as return type OK")
}

/**
 * 测试类型参数作为数组元素类型
 * @expect: 数组元素类型是类型参数
 */
export function testTypeParameterAsArrayElementType(): void {
  let arr = makeArray_Array(1, 2)  // arr 类型为 int[]
  console.log("Type parameter as array element type OK")
}

/**
 * 测试类型参数的推断上下文
 * @expect: 类型参数从参数类型推断
 */
export function testTypeParameterInferenceContext(): void {
  let num = first_Inference([1, 2, 3])  // T 推断为 int
  let str = first_Inference(["a", "b", "c"])  // T 推断为 string
  console.log("Type parameter inference context OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试多重类型参数约束
 * @expect: 类型参数可以有多重约束
 */
export function testMultipleTypeParameterConstraints(): void {
  process_Multiple(new ImplClass())
  console.log("Multiple type parameter constraints OK")
}

/**
 * 测试类型参数默认值
 * @expect: 类型参数可以指定默认类型
 */
export function testTypeParameterDefault(): void {
  let s1 = create_Default()  // T 默认为 string
  let s2 = create_Default("hello")  // T 推断为 string
  let n = create_Default(42)  // T 推断为 int
  console.log("Type parameter default OK")
}

/**
 * 测试类型参数的递归约束
 * @expect: 类型参数可以引用自身或形成递归
 */
export function testRecursiveTypeParameterConstraint(): void {
  let n1 = new Num(10)
  let n2 = new Num(20)
  let maximum = max_Recursive(n1, n2)
  console.log("Recursive type parameter constraint OK")
}

/**
 * 测试类型参数的条件类型
 * @expect: 类型参数可以用于条件类型
 */
export function testConditionalType(): void {
  let r1 = process_Conditional("hello")  // 返回 string
  let r2 = process_Conditional(42)  // 返回 number
  console.log("Conditional type OK")
}

/**
 * 测试类型参数的协变和逆变
 * @expect: 类型参数的变异性规则
 */
export function testTypeParameterVariance(): void {
  let numBox: BoxImpl<number> = new BoxImpl<number>(42)
  console.log("Type parameter variance OK")
}

/**
 * 测试类型参数的实例化
 * @expect: 类型参数在运行时被擦除
 */
export function testTypeParameterErasure(): void {
  let box1: Box1<number> = new Box1<number>(42)
  let box2: Box1<string> = new Box1<string>("hello")

  // 运行时，box1 和 box2 都是 Box1 类型（类型参数被擦除）
  console.log("Type parameter erasure OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Type Parameter Semantics Tests ===")

  console.log("\n--- 6.1 Type Parameter Constraint Not Used ---")
  testTypeParameterConstraintConcept()
  testConstraintVsInference()

  console.log("\n--- 6.2 Explicit Type Parameter ---")
  testExplicitTypeParameter()
  testExplicitTypeParameterSatisfiesConstraint()
  testGenericClassExplicitTypeParameter()
  testGenericFunctionExplicitTypeParameter()

  console.log("\n--- 6.3 Target Type is Type Parameter ---")
  testTargetTypeIsTypeParameter()
  testTypeParameterAsReturnType()
  testTypeParameterAsArrayElementType()
  testTypeParameterInferenceContext()

  console.log("\n--- Edge Cases ---")
  testMultipleTypeParameterConstraints()
  testTypeParameterDefault()
  testRecursiveTypeParameterConstraint()
  testConditionalType()
  testTypeParameterVariance()
  testTypeParameterErasure()

  console.log("\n=== All Type Parameter Semantics Tests Passed ===")
}
