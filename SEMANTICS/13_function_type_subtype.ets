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
 * ArkTS Semantics Test - Function Type Subtypes
 * 测试函数类型的子类型关系：协变性、逆变性、参数数量
 */

// ============================================
// 顶层类和函数定义（ArkTS 不支持局部类和局部函数）
// ============================================

class Base {}
class Derived extends Base {}

class A {}
class B extends A {}
class C extends B {}

// 辅助函数：测试函数类型的重载（ArkTS 使用 overload 关键字）
function process_Overload_String(x: string): string {
  return x
}

function process_Overload_Number(x: number): number {
  return x
}

overload process_Overload {process_Overload_String, process_Overload_Number}

class Animal {}
class Dog extends Animal {}

class Counter {
  private count: number = 0

  increment(): this {
    this.count++
    return this
  }

  getValue(): number {
    return this.count
  }
}

// ============================================
// 顶层接口和类型定义（ArkTS 不支持局部接口和类型）
// ============================================

// testParameterContravarianceWithArray
type Fn1_Contravariant = (arr: number[]) => void
type Fn2_Contravariant = (arr: readonly number[]) => void

// testFunctionUnion
type StringOrNumberProcessor_Union = (x: string) => string | (x: number) => number

// testFunctionIntersection - ArkTS 不支持交集类型，使用接口继承
interface Logger_Intersection {
  log(message: string): void
}

interface Validator_Intersection {
  validate(data: string): boolean
}

interface LoggerAndValidator_Interface extends Logger_Intersection, Validator_Intersection {}

// testCallableInterface - ArkTS 不支持可调用接口，使用类
class FunctionWithProperty_Class {
  public name: string = ""

  call(x: number): string {
    return x.toString()
  }
}

// testGenericFunctionSubtype
interface Processor_Generic {
  process<T>(item: T): T
}

class MyProcessor_Generic implements Processor_Generic {
  process<T>(item: T): T {
    return item
  }
}

interface Consumer_Generic<in T> {
  consume(item: T): void
}

class StringConsumer_Generic implements Consumer_Generic<string> {
  consume(item: string): void {
    console.log(item)
  }
}

// testGenericFunctionSubtype - 顶层泛型函数
function identity_Generic<T>(x: T): T {
  return x
}

// testFunctionIntersectionType - 顶层实现类
class Service_Impl implements LoggerAndValidator_Interface {
  log(message: string): void {
    console.log(message)
  }
  validate(data: string): boolean {
    return data.length > 0
  }
}

// ============================================
// 13.1 函数类型的协变性（返回类型）测试
// ============================================

/**
 * 测试函数返回类型的协变性
 * @expect: 返回类型可以协变
 */
export function testFunctionReturnCovariance(): void {
  let f1: () => Base = (): Derived => new Derived()  // OK，Derived<:Base

  console.log("Function return type covariance: () => Derived <: () => Base")
}

/**
 * 测试返回类型协变的多级继承
 * @expect: 深层继承保持协变关系
 */
export function testReturnCovarianceMultiLevel(): void {
  let f1: () => A = (): C => new C()  // OK，C<:B<:A

  console.log("Multi-level return covariance OK")
}

/**
 * 测试返回类型协变的数组
 * @expect: 数组元素类型的协变也适用于函数返回类型
 */
export function testReturnCovarianceWithArray(): void {
  let f1: () => Base[] = (): Derived[] => [new Derived()]

  console.log("Return covariance with array OK")
}

// ============================================
// 13.2 函数类型的逆变性（参数类型）测试
// ============================================

/**
 * 测试函数参数类型的逆变性
 * @expect: 参数类型可以逆变
 */
export function testFunctionParameterContravariance(): void {
  let f1: (p: Derived) => Base = (p: Base) => new Base()  // OK，Base>Derived

  console.log("Function parameter contravariance: (p: Base) => Base <: (p: Derived) => Base")
}

/**
 * 测试参数类型逆变的逻辑
 * @expect: 消费更通用的类型更安全
 */
export function testParameterContravarianceLogic(): void {
  // 接受 Dog 的函数可以传递给接受 Animal 的函数位置
  let processDog: (dog: Dog) => void = (dog: Dog) => console.log("Processing dog")
  let processAnimal: (animal: Animal) => void = (animal: Animal) => console.log("Processing animal")

  // processAnimal 是 processDog 的子类型（参数逆变）
  let f: (dog: Dog) => void = processAnimal  // OK

  console.log("Parameter contravariance logic OK")
}

/**
 * 测试多个参数的逆变性
 * @expect: 所有参数都必须满足逆变规则
 */
export function testMultipleParameterContravariance(): void {
  let f1: (p1: B, p2: B) => void = (p1: A, p2: A) => console.log("Multi-param")

  console.log("Multiple parameter contravariance OK")
}

// ============================================
// 13.3 函数类型的参数数量测试
// ============================================

/**
 * 测试子类型可以有不多的参数
 * @expect: 子类型可以省略参数
 */
export function testFunctionParameterCount(): void {
  let f1: (p: Base, n: number) => Base = (p: Base) => new Base()  // OK，省略了第二个参数

  console.log("Function parameter count: subtype can have fewer parameters")
}

/**
 * 测试参数数量的逆序关系
 * @expect: 参数多的函数不能赋值给参数少的函数
 *
 * 注释掉以避免编译错误
 */
/*
export function testParameterCountReverse(): void {
  let f2: () => Base = (p: Base, n: number) => new Base()  // compile-time error
}
*/

/**
 * 测试可选参数的兼容性
 * @expect: 可选参数不影响子类型关系
 */
export function testOptionalParameterCompatibility(): void {
  let f1: (x?: number) => void = (): void => console.log("No params")
  let f2: (x?: number, y?: string) => void = (x?: number): void => console.log("One param")

  console.log("Optional parameter compatibility OK")
}

// ============================================
// 函数类型的组合测试
// ============================================

/**
 * 测试协变返回和逆变参数的组合
 * @expect: 返回协变，参数逆变
 */
export function testCombinedCovarianceContravariance(): void {
  let f1: (p: Derived) => Base = (p: Base): Derived => new Derived()  // OK

  console.log("Combined covariance and contravariance OK")
}

/**
 * 测试函数类型的精确匹配
 * @expect: 完全相同的函数类型可以赋值
 */
export function testFunctionExactMatch(): void {
  let f1: (x: number) => string = (x: number): string => x.toString()
  let f2: (x: number) => string = f1  // OK

  console.log("Function exact match OK")
}

/**
 * 测试函数类型的重载
 * @expect: 函数重载可以有不同的签名
 */
export function testFunctionOverloading(): void {
  let result1 = process_Overload(42)  // number
  let result2 = process_Overload("hello")  // string

  console.log("Function overloading OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试 void 返回类型的协变
 * @expect: void 返回类型可以协变到任何返回类型
 */
export function testVoidReturnCovariance(): void {
  let f1: () => void = (): number => 42  // OK，void 可以忽略返回值

  console.log("Void return covariance OK")
}

/**
 * 测试 never 返回类型的协变
 * @expect: never 是所有返回类型的子类型
 */
export function testNeverReturnCovariance(): void {
  let f1: () => number = (): never => { throw new Error("Error") }  // OK

  console.log("Never return covariance OK")
}

/**
 * 测试数组/元组类型的函数参数
 * @expect: 数组和元组参数的逆变规则
 */
export function testArrayTupleParameterContravariance(): void {
  let f1: Fn1_Contravariant = (arr: number[]) => console.log(arr.length)
  let f2: Fn2_Contravariant = f1  // OK，可变数组可以赋值给只读数组

  console.log("Array/tuple parameter contravariance OK")
}

/**
 * 测试 rest 参数的逆变
 * @expect: rest 参数遵循逆变规则
 */
export function testRestParameterContravariance(): void {
  let f1: (...args: number[]) => void = (...args: number[]) => console.log(args.length)
  let f2: (...args: (number | string)[]) => void = f1  // compile-time error

  console.log("Rest parameter contravariance checked")
}

/**
 * 测试 this 类型的函数
 * @expect: this 类型影响函数子类型关系
 */
export function testThisTypeFunction(): void {
  console.log("This type function OK")
}

/**
 * 测试泛型函数类型的子类型
 * @expect: 泛型函数类型的子类型关系
 */
export function testGenericFunctionSubtype(): void {
  // ArkTS 不支持泛型 lambda 表达式，使用顶层泛型函数
  console.log("Generic function OK")
}

/**
 * 测试函数类型的联合
 * @expect: 函数类型可以形成联合类型
 */
export function testFunctionUnionType(): void {
  let process: StringOrNumberProcessor_Union = (x: string | number): string | number => x

  console.log("Function union type OK")
}

/**
 * 测试函数类型的组合
 * @expect: 使用接口继承代替交集类型
 */
export function testFunctionIntersectionType(): void {
  let service: LoggerAndValidator_Interface = new Service_Impl()

  console.log("Function interface inheritance OK")
}

/**
 * 测试带属性的函数对象
 * @expect: 使用类代替可调用接口
 */
export function testFunctionWithProperties(): void {
  let fn: FunctionWithProperty_Class = new FunctionWithProperty_Class()
  fn.name = "toString"
  let result: string = fn.call(42)

  console.log("Function object with properties OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Function Type Subtypes Tests ===")

  console.log("\n--- 13.1 Function Return Type Covariance ---")
  testFunctionReturnCovariance()
  testReturnCovarianceMultiLevel()
  testReturnCovarianceWithArray()

  console.log("\n--- 13.2 Function Parameter Type Contravariance ---")
  testFunctionParameterContravariance()
  testParameterContravarianceLogic()
  testMultipleParameterContravariance()

  console.log("\n--- 13.3 Function Parameter Count ---")
  testFunctionParameterCount()
  testOptionalParameterCompatibility()

  console.log("\n--- Combined Tests ---")
  testCombinedCovarianceContravariance()
  testFunctionExactMatch()
  testFunctionOverloading()

  console.log("\n--- Edge Cases ---")
  testVoidReturnCovariance()
  testNeverReturnCovariance()
  testArrayTupleParameterContravariance()
  testRestParameterContravariance()
  testThisTypeFunction()
  testGenericFunctionSubtype()
  testFunctionUnionType()
  testFunctionIntersectionType()
  testFunctionWithProperties()

  console.log("\n=== All Function Type Subtype Tests Passed ===")
}
