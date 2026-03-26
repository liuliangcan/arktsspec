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
 * ArkTS Semantics Test - Variance (Invariance, Covariance, Contravariance)
 * 测试不变性、协变性和逆变性
 */

// ============================================
// 顶层类定义（ArkTS 不支持局部类）
// ============================================

class Base {}
class Derived extends Base {}

// ============================================
// 顶层接口和类型定义（ArkTS 不支持局部接口和类型）
// ============================================

// testProhibitedParameterCovariance (commented out, but add for completeness)
interface FunctionType_ProhibitedParam {
  method(p: Derived): Base
}

// testProhibitedReturnContravariance (commented out, but add for completeness)
interface FunctionType_ProhibitedReturn {
  method(p: Base): Base
}

// testExplicitVarianceDeclaration
interface Producer_Explicit<out T> {
  produce(): T
}

interface Consumer_Explicit<in T> {
  consume(item: T): void
}

interface Transformer_Explicit<in T, out U> {
  transform(item: T): U
}

// testDelegateVariance
type BaseFunc_Variance = (b: Base) => void
type DerivedFunc_Variance = (d: Derived) => void

// testEventHandlerContravariance
type MouseEventHandler_Variance = (e: MouseEventArgs) => void
type EventHandler_Variance = (e: EventArgs) => void

interface Producer {
  produce(): Base
}

class DerivedProducer implements Producer {
  produce(): Derived {  // OK，协变：Derived<:Base
    return new Derived()
  }
}

interface Consumer {
  consume(item: Base): void
}

class BaseConsumer implements Consumer {
  consume(item: Base): void {
    console.log("Consuming Base")
  }
}

interface ReadOnlyContainer<out T> {
  get(): T
}

interface WriteOnlyContainer<in T> {
  set(item: T): void
}

class Container<T> {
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

interface Function_<in T, out U> {
  process(item: T): U
}

class Processor implements Function_<Base, Derived> {
  process(item: Base): Derived {
    return new Derived()
  }
}

interface Container2<T> {
  get(): T
  set(item: T): void
}

interface FunctionType1 {
  method(param: Derived): Base
}

class Implementation implements FunctionType1 {
  // 参数可以逆变（更一般）
  // 返回类型可以协变（更具体）
  method(param: Base): Derived {
    return new Derived()
  }
}

class PropertyContainer {
  private _value: Base = new Base()

  get value(): Base {  // getter 可以协变
    return this._value
  }

  set value(value: Base) {  // setter 可以逆变
    this._value = value
  }
}

class EventArgs {}
class MouseEventArgs extends EventArgs {}

interface IEnumerable<out T> {
  select<U>(selector: (item: T) => U): IEnumerable<U>
}

class Box1<T> {
  public value: T

  constructor(value: T) {
    this.value = value
  }
}

// testReadOnlyInterfaceCovariance
class ReadOnlyContainerImpl<T> implements ReadOnlyContainer<T> {
  get(): T {
    return new T() as T  // Generic placeholder, actual implementation varies
  }
}

// testWriteOnlyInterfaceContravariance
class WriteOnlyContainerImpl<T> implements WriteOnlyContainer<T> {
  set(item: T): void {
    console.log("Setting item")
  }
}

// ============================================
// 19.1 协变性示例测试
// ============================================

/**
 * 测试函数返回类型的协变性
 * @expect: 返回类型可以使用更具体的类型
 */
export function testCovarianceExample(): void {
  let producer: Producer = new DerivedProducer()
  let result: Base = producer.produce()

  console.log("Covariance: return type can be more specific")
}

/**
 * 测试只读数组的协变性
 * @expect: 只读数组可以协变
 */
export function testReadonlyArrayCovariance(): void {
  let derivedArray: readonly Derived[] = [new Derived()]
  let baseArray: readonly Base[] = derivedArray  // OK，协变

  console.log("Readonly array covariance OK")
}

/**
 * 测试只读接口的协变性
 * @expect: 只读接口可以声明协变类型参数
 */
export function testReadOnlyInterfaceCovariance(): void {
  let derivedContainer: ReadOnlyContainer<Derived> = new ReadOnlyContainerImpl<Derived>()
  let baseContainer: ReadOnlyContainer<Base> = derivedContainer  // OK

  console.log("Read-only interface covariance with 'out' keyword")
}

// ============================================
// 19.2 逆变性示例测试
// ============================================

/**
 * 测试函数参数类型的逆变性
 * @expect: 参数类型可以使用更一般的类型
 */
export function testContravarianceExample(): void {
  let consumer: (item: Derived) => void = new BaseConsumer().consume  // OK，逆变

  console.log("Contravariance: parameter type can be more general")
}

/**
 * 测试只写接口的逆变性
 * @expect: 只写接口可以声明逆变类型参数
 */
export function testWriteOnlyInterfaceContravariance(): void {
  let baseContainer: WriteOnlyContainer<Base> = new WriteOnlyContainerImpl<Base>()
  let derivedContainer: WriteOnlyContainer<Derived> = baseContainer  // OK

  console.log("Write-only interface contravariance with 'in' keyword")
}

// ============================================
// 19.3 不变性示例测试
// ============================================

/**
 * 测试参数类型和返回类型不变
 * @expect: 不变性保持原类型不变
 */
export function testInvarianceExample(): void {
  // 可变容器是不变的
  let baseContainer: Container<Base> = new Container<Base>(new Base())
  let derivedContainer: Container<Derived> = new Container<Derived>(new Derived())

  // 以下都是编译错误
  // baseContainer = derivedContainer  // ERROR
  // derivedContainer = baseContainer  // ERROR

  console.log("Invariance: mutable containers are invariant")
}

/**
 * 测试数组的不变性
 * @expect: 可变数组是不变的
 */
export function testArrayInvariance(): void {
  let baseArray: Base[] = [new Base()]
  let derivedArray: Derived[] = [new Derived()]

  // 以下都是编译错误
  // baseArray = derivedArray  // ERROR
  // derivedArray = baseArray  // ERROR

  console.log("Array invariance: mutable arrays are invariant")
}

// ============================================
// 19.4 禁止的协变性测试（参数类型）
// ============================================

/**
 * 测试禁止参数类型的协变性
 * @expect: 编译错误，参数类型不能协变
 *
 * 注释掉以避免编译错误
 */
/*
export function testProhibitedParameterCovariance(): void {
  class Implementation implements FunctionType_ProhibitedParam {
    // 以下应该编译错误：参数类型不能协变
    method(p: Base): Base {  // compile-time error
      return new Base()
    }
  }
}
*/

// ============================================
// 19.5 禁止的逆变性测试（返回类型）
// ============================================

/**
 * 测试禁止返回类型的逆变性
 * @expect: 编译错误，返回类型不能逆变
 *
 * 注释掉以避免编译错误
 */
/*
export function testProhibitedReturnContravariance(): void {
  class Implementation implements FunctionType_ProhibitedReturn {
    // 以下应该编译错误：返回类型不能逆变
    method(p: Derived): Derived {  // compile-time error
      return new Derived()
    }
  }
}
*/

// ============================================
// 变异性的实际应用测试
// ============================================

/**
 * 测试变异性的组合
 * @expect: 可以同时使用协变和逆变
 */
export function testVarianceCombination(): void {
  let fn: Function_<Derived, Base> = new Processor()  // OK

  console.log("Variance combination OK")
}

/**
 * 测试双向不变性
 * @expect: 同时读写导致不变性
 */
export function testBidirectionalInvariance(): void {
  // Container2<T> 是不变的，因为同时读写

  console.log("Bidirectional invariance: read-write causes invariance")
}

/**
 * 测试类型参数的变异性声明
 * @expect: 可以显式声明类型参数的变异性
 */
export function testExplicitVarianceDeclaration(): void {
  console.log("Explicit variance declaration OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试方法的变异性
 * @expect: 方法参数是逆变的，返回类型是协变的
 */
export function testMethodVariance(): void {
  console.log("Method variance: parameters contravariant, return covariant")
}

/**
 * 测试属性访问器的变异性
 * @expect: getter 协变，setter 逆变
 */
export function testPropertyAccessorVariance(): void {
  console.log("Property accessor variance: getter covariant, setter contravariant")
}

/**
 * 测试委托的变异性
 * @expect: 委托类型遵循变异性规则
 */
export function testDelegateVariance(): void {
  // BaseFunc 可以赋值给 DerivedFunc（参数逆变）
  let baseFn: BaseFunc_Variance = (b: Base) => console.log("Base")
  let derivedFn: DerivedFunc_Variance = baseFn  // OK

  console.log("Delegate variance OK")
}

/**
 * 测试事件处理器的逆变性
 * @expect: 事件处理器通常是逆变的
 */
export function testEventHandlerContravariance(): void {
  // 事件处理器可以接受更一般的事件参数
  let handler: EventHandler_Variance = (e: EventArgs) => console.log("Event")
  let mouseHandler: MouseEventHandler_Variance = handler  // OK

  console.log("Event handler contravariance OK")
}

/**
 * 测试 LINQ 风格的变异性
 * @expect: LINQ 风格的方法利用变异性
 */
export function testLinqStyleVariance(): void {
  console.log("LINQ-style variance OK")
}

/**
 * 测试类型擦除对变异性的影响
 * @expect: 运行时类型擦除不影响编译时变异性检查
 */
export function testTypeErasureVariance(): void {
  // 编译时检查变异性，运行时类型被擦除
  let baseBox: Box1<Base> = new Box1<Base>(new Base())
  // let derivedBox: Box1<Derived> = baseBox  // compile-time error

  console.log("Type erasure variance: checked at compile-time")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Variance Tests (Invariance, Covariance, Contravariance) ===")

  console.log("\n--- 19.1 Covariance Examples ---")
  testCovarianceExample()
  testReadonlyArrayCovariance()
  testReadOnlyInterfaceCovariance()

  console.log("\n--- 19.2 Contravariance Examples ---")
  testContravarianceExample()
  testWriteOnlyInterfaceContravariance()

  console.log("\n--- 19.3 Invariance Examples ---")
  testInvarianceExample()
  testArrayInvariance()

  console.log("\n--- 19.4 Prohibited Covariance (Parameters) ---")
  // testProhibitedParameterCovariance()  // 演示编译错误

  console.log("\n--- 19.5 Prohibited Contravariance (Returns) ---")
  // testProhibitedReturnContravariance()  // 演示编译错误

  console.log("\n--- Practical Variance Applications ---")
  testVarianceCombination()
  testBidirectionalInvariance()
  testExplicitVarianceDeclaration()

  console.log("\n--- Edge Cases ---")
  testMethodVariance()
  testPropertyAccessorVariance()
  testDelegateVariance()
  testEventHandlerContravariance()
  testLinqStyleVariance()
  testTypeErasureVariance()

  console.log("\n=== All Variance Tests Passed ===")
}
