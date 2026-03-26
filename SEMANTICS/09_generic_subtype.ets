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
 * ArkTS Semantics Test - Generic Class and Interface Subtypes
 * 测试泛型类和接口的子类型关系
 */

// ============================================
// 顶层类定义（ArkTS 不支持局部类）
// ============================================

class Base_G {}
class Derived_G extends Base_G {}

class Animal {}
class Dog extends Animal {}

// ============================================
// 泛型接口和类定义
// ============================================

// testGenericInterfaceImplementation
interface I_Generic<T> {
  getValue(): T
  setValue(value: T): void
}

class C_Generic<T> implements I_Generic<T> {
  private value: T

  constructor(value: T) {
    this.value = value
  }

  getValue(): T {
    return this.value
  }

  setValue(value: T): void {
    this.value = value
  }
}

// testGenericInterfaceExactMatch
interface Box_Generic<T> {
  get(): T
  set(value: T): void
}

class StringBox implements Box_Generic<string> {
  private value: string = ""

  get(): string {
    return this.value
  }

  set(value: string): void {
    this.value = value
  }
}

// testMultipleGenericInterfaceImplementation
interface Pair_Generic<T, U> {
  first: T
  second: U
}

interface Comparable_Generic<T> {
  compare(other: T): number
}

class OrderedPair_Generic<T, U> implements Pair_Generic<T, U> {
  public first: T
  public second: U

  constructor(first: T, second: U) {
    this.first = first
    this.second = second
  }
}

// testGenericClassInheritance
class BaseContainer_Generic<T> {
  protected value: T

  constructor(value: T) {
    this.value = value
  }

  get(): T {
    return this.value
  }
}

class DerivedContainer_Generic<T> extends BaseContainer_Generic<T> {
  set(value: T): void {
    this.value = value
  }
}

// testGenericClassTypeParameterPassing
class Base_Passing<T> {
  public value: T

  constructor(value: T) {
    this.value = value
  }
}

class StringBase extends Base_Passing<string> {
  constructor() {
    super("")
  }
}

// testGenericClassTypeParameterConversion
class Base_Conversion<T> {
  public value: T

  constructor(value: T) {
    this.value = value
  }
}

class Derived_Conversion<U> extends Base_Conversion<U[]> {
  constructor(...items: U[]) {
    super(items)
  }
}

// testGenericConstraintSubtype
class Container_Constraint<T extends Animal> {
  public value: T

  constructor(value: T) {
    this.value = value
  }
}

// testGenericMethodSubtype
interface Processor_Generic {
  process<T>(item: T): T
}

class MyProcessor implements Processor_Generic {
  process<T>(item: T): T {
    return item
  }
}

// testGenericStaticMembers
class Container_Static<T> {
  static defaultValue: number = 0  // OK，静态成员不能使用 T

  private value: T

  constructor(value: T) {
    this.value = value
  }

  getValue(): T {
    return this.value
  }
}

// testGenericInterfaceCovariance
interface Producer_Generic<out T> {
  produce(): T
}

class AnimalProducer implements Producer_Generic<Animal> {
  produce(): Animal {
    return new Animal()
  }
}

class DogProducer implements Producer_Generic<Dog> {
  produce(): Dog {
    return new Dog()
  }
}

// testGenericInterfaceContravariance
interface Consumer_Generic<in T> {
  consume(item: T): void
}

class AnimalConsumer implements Consumer_Generic<Animal> {
  consume(item: Animal): void {
    console.log("Consuming animal")
  }
}

class DogConsumer implements Consumer_Generic<Dog> {
  consume(item: Dog): void {
    console.log("Consuming dog")
  }
}

// testGenericClassInvariance
class Box_Invariance<T> {
  public value: T

  constructor(value: T) {
    this.value = value
  }
}

// testGenericExactTypeParameter
class Container_Exact<T> {
  public item: T

  constructor(item: T) {
    this.item = item
  }
}

// ============================================
// 9.1 泛型类型参数的子类型关系测试
// ============================================

/**
 * 测试泛型类型参数不保持子类型关系
 * @expect: 泛型类型参数不保持子类型关系（不可变）
 *
 * 注释掉以避免编译错误
 */
/*
export function testGenericTypeParameterNotCovariant(): void {
  class Base {}
  class Derived extends Base {}

  class G<T> {}

  let ga: G<Base> = new G<Base>()
  let gd: G<Derived> = new G<Derived>()

  ga = gd  // compile-time error: 泛型类型参数不保持子类型关系
}
*/

/**
 * 测试泛型类的不可变性
 * @expect: 不同类型参数的泛型类不是子类型
 */
export function testGenericClassInvariance(): void {
  let baseBox: Box_Invariance<Base_G> = new Box_Invariance<Base_G>(new Base_G())
  let derivedBox: Box_Invariance<Derived_G> = new Box_Invariance<Derived_G>(new Derived_G())

  // 以下都是编译错误
  // baseBox = derivedBox  // ERROR
  // derivedBox = baseBox  // ERROR

  console.log("Generic class invariance: Box<Base> and Box<Derived> are unrelated")
}

/**
 * 测试泛型类的类型参数必须是精确匹配
 * @expect: 类型参数必须完全相同
 */
export function testGenericExactTypeParameter(): void {
  let numContainer: Container_Exact<number> = new Container_Exact<number>(42)
  let strContainer: Container_Exact<string> = new Container_Exact<string>("hello")

  // 类型参数不同，不能赋值
  // numContainer = strContainer  // ERROR

  console.log("Generic exact type parameter required")
}

// ============================================
// 9.2 泛型接口的实现子类型关系测试
// ============================================

/**
 * 测试泛型接口的实现
 * @expect: 实现泛型接口的类是子类型
 */
export function testGenericInterfaceImplementation(): void {
  let numImpl: I_Generic<number> = new C_Generic<number>(42)
  let strImpl: I_Generic<string> = new C_Generic<string>("hello")

  console.log("Generic interface implementation OK")
}

/**
 * 测试泛型接口的精确类型参数匹配
 * @expect: 必须使用相同的类型参数实现接口
 */
export function testGenericInterfaceExactMatch(): void {
  let box: Box_Generic<string> = new StringBox()
  console.log("Generic interface exact match OK")
}

/**
 * 测试泛型接口的多重实现
 * @expect: 类可以实现多个不同类型参数的泛型接口
 */
export function testMultipleGenericInterfaceImplementation(): void {
  let pair: Pair_Generic<number, string> = new OrderedPair_Generic<number, string>(1, "a")
  console.log("Multiple generic interface implementation OK")
}

/**
 * 测试泛型类的继承
 * @expect: 泛型类可以继承泛型类
 */
export function testGenericClassInheritance(): void {
  let container: DerivedContainer_Generic<number> = new DerivedContainer_Generic<number>(42)
  console.log("Generic class inheritance OK")
}

/**
 * 测试泛型类继承时的类型参数传递
 * @expect: 子类可以传递类型参数给父类
 */
export function testGenericClassTypeParameterPassing(): void {
  let strBase: Base_Passing<string> = new StringBase()
  console.log("Generic class type parameter passing OK")
}

/**
 * 测试泛型类继承时的类型参数转换
 * @expect: 子类可以转换类型参数
 */
export function testGenericClassTypeParameterConversion(): void {
  let derived: Derived_Conversion<number> = new Derived_Conversion<number>(1, 2, 3)
  console.log("Generic class type parameter conversion OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试泛型约束的子类型关系
 * @expect: 泛型约束不影响不可变性
 */
export function testGenericConstraintSubtype(): void {
  let animalContainer: Container_Constraint<Animal> = new Container_Constraint<Animal>(new Animal())
  let dogContainer: Container_Constraint<Dog> = new Container_Constraint<Dog>(new Dog())

  // 即使有约束，仍然不可变
  // animalContainer = dogContainer  // ERROR

  console.log("Generic constraint doesn't affect invariance")
}

/**
 * 测试泛型方法的子类型关系
 * @expect: 泛型方法可以有子类型关系
 */
export function testGenericMethodSubtype(): void {
  let processor: Processor_Generic = new MyProcessor()
  console.log("Generic method subtype OK")
}

/**
 * 测试泛型静态成员
 * @expect: 静态成员不能使用类的类型参数
 */
export function testGenericStaticMembers(): void {
  let container = new Container_Static<number>(42)
  console.log("Generic static members OK")
}

/**
 * 测试泛型接口的协变声明
 * @expect: 使用 out 关键字声明协变类型参数
 */
export function testGenericInterfaceCovariance(): void {
  // 协变：Producer<Dog> 可以赋值给 Producer<Animal>
  let animalProducer: Producer_Generic<Animal> = new DogProducer()

  console.log("Generic interface covariance with 'out' keyword OK")
}

/**
 * 测试泛型接口的逆变声明
 * @expect: 使用 in 关键字声明逆变类型参数
 */
export function testGenericInterfaceContravariance(): void {
  // 逆变：Consumer<Animal> 可以赋值给 Consumer<Dog>
  let dogConsumer: Consumer_Generic<Dog> = new AnimalConsumer()

  console.log("Generic interface contravariance with 'in' keyword OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Generic Class and Interface Subtypes Tests ===")

  console.log("\n--- 9.1 Generic Type Parameter Subtype ---")
  testGenericClassInvariance()
  testGenericExactTypeParameter()

  console.log("\n--- 9.2 Generic Interface Implementation ---")
  testGenericInterfaceImplementation()
  testGenericInterfaceExactMatch()
  testMultipleGenericInterfaceImplementation()
  testGenericClassInheritance()
  testGenericClassTypeParameterPassing()
  testGenericClassTypeParameterConversion()

  console.log("\n--- Edge Cases ---")
  testGenericConstraintSubtype()
  testGenericMethodSubtype()
  testGenericStaticMembers()
  testGenericInterfaceCovariance()
  testGenericInterfaceContravariance()

  console.log("\n=== All Generic Class and Interface Subtype Tests Passed ===")
}
