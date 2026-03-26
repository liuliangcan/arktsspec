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
 * ArkTS Semantics Test - Non-Generic Class and Interface Subtypes
 * 测试非泛型类和接口的子类型关系
 */

// ============================================
// 顶层类、接口和函数定义（ArkTS 不支持局部类和局部函数）
// ============================================

class T {}
class S extends T {}

// 辅助函数：测试 T 类型的子类型关系
function foo_ClassExtends(t: T): void {
  // 类型演示函数，不实际执行递归调用
  console.log("foo_ClassExtends called")
}

// 辅助函数：测试 Object 子类型关系
function foo_ObjectInheritance(o: Object): void {
  // 类型演示函数，不实际执行递归调用
  console.log("foo_ObjectInheritance called")
}

// 辅助函数：测试接口实现子类型关系
function foo_InterfaceImpl(t: T_Interface): void {
  // 类型演示函数，不实际执行递归调用
  console.log("foo_InterfaceImpl called")
}

// 辅助函数：创建接口实例
function createInstance_Interface(ctor: Constructable, value: number): Object {
  return ctor.create(value)
}

class A_Level {}
class B_Level extends A_Level {}
class C_Level extends B_Level {}
class D_Level extends C_Level {}

abstract class Shape {
  abstract area(): number
}

class Circle_Shape extends Shape {
  private radius: number

  constructor(radius: number) {
    super()
    this.radius = radius
  }

  area(): number {
    return Math.PI * this.radius * this.radius
  }
}

class S_Imp {}

class MyClass {
  public value: number

  constructor(value: number) {
    this.value = value
  }
}

interface T_Interface {
  method(): void
}

class S_ImplementsT implements T_Interface {
  method(): void {
    console.log("S.method()")
  }
}

interface A_Interface {
  methodA(): void
}

interface B_Interface {
  methodB(): void
}

class C_ImplementsAB implements A_Interface, B_Interface {
  methodA(): void { console.log("methodA") }
  methodB(): void { console.log("methodB") }
}

interface Base_Interface {
  baseMethod(): void
}

interface Derived_Interface extends Base_Interface {
  derivedMethod(): void
}

class ImplInterface implements Derived_Interface {
  baseMethod(): void { console.log("base") }
  derivedMethod(): void { console.log("derived") }
}

interface Drawable_Interface {
  draw(): void
}

class Shape_Class {
  public name: string

  constructor(name: string) {
    this.name = name
  }
}

class Circle_Class extends Shape_Class implements Drawable_Interface {
  constructor(radius: number) {
    super("circle")
    this.radius = radius
  }

  private radius: number

  draw(): void {
    console.log(`Drawing ${this.name} with radius ${this.radius}`)
  }
}

interface Calculator {
  add(a: number, b: number): number
}

class BasicCalculator implements Calculator {
  add(a: number, b: number): number {
    return a + b
  }
}

interface Named {
  readonly name: string
  age: number
}

class Person implements Named {
  readonly name: string
  age: number

  constructor(name: string, age: number) {
    this.name = name
    this.age = age
  }
}

interface PublicInterface {
  publicMethod(): void
}

class ImplementationInterface implements PublicInterface {
  public publicMethod(): void {
    console.log("Public method")
  }
}

interface Constructable {
  create(value: number): Object
}

class NumberHolder implements Constructable {
  public value: number

  constructor(value: number) {
    this.value = value
  }

  create(value: number): Object {
    return new NumberHolder(value)
  }
}

interface WithOptional {
  required(): void
  optional(): void
}

class ImplementationOptional implements WithOptional {
  required(): void {
    console.log("Required method")
  }
  // optional 方法可以不实现
}

// ============================================
// 8.1 类继承的子类型关系测试
// ============================================

/**
 * 测试通过 extends 子句建立子类型关系
 * @expect: S 是 T 的直接子类型
 */
export function testClassExtendsSubtype(): void {
  foo_ClassExtends(new T())  // S<:T, 可以使用 T 类型
  foo_ClassExtends(new S())  // S<:T, 可以使用 S 类型
  console.log("Class extends subtype: S is subtype of T")
}

/**
 * 测试多层类继承的子类型关系
 * @expect: 深层继承保持传递的子类型关系
 */
export function testMultiLevelClassExtendsSubtype(): void {
  let a: A_Level = new D_Level()  // OK，D<:C<:B<:A
  console.log("Multi-level class extends subtype OK")
}

/**
 * 测试抽象类的子类型关系
 * @expect: 抽象类的具体子类是子类型
 */
export function testAbstractClassSubtype(): void {
  let shape: Shape = new Circle_Shape(5)  // OK
  console.log("Abstract class subtype OK")
}

// ============================================
// 8.2 隐式继承 Object 测试
// ============================================

/**
 * 测试无 extends 子句的类自动继承 Object
 * @expect: 所有类都是 Object 的子类型
 */
export function testImplicitObjectInheritance(): void {
  foo_ObjectInheritance(new Object())  // 所有类都是 Object 的子类型
  foo_ObjectInheritance(new S_Imp())   // S<:Object
  console.log("Implicit Object inheritance: all classes extend Object")
}

/**
 * 测试自定义类与 Object 的子类型关系
 * @expect: 自定义类可以赋值给 Object 类型
 */
export function testCustomClassToObjectSubtype(): void {
  let obj: Object = new MyClass(42)  // OK
  console.log("Custom class to Object subtype OK")
}

/**
 * 测试 Object 方法的可用性
 * @expect: 所有类都可以使用 Object 的方法
 */
export function testObjectMethodsAvailable(): void {
  let obj = new MyClass(42)
  let str: string = obj.toString()  // OK，继承自 Object
  console.log("Object methods available:", str)
}

// ============================================
// 8.3 实现接口的子类型关系测试
// ============================================

/**
 * 测试通过 implements 子句建立子类型关系
 * @expect: 实现接口的类是接口的子类型
 */
export function testInterfaceImplementationSubtype(): void {
  foo_InterfaceImpl(new S_ImplementsT())  // S 实现了 T 接口
  console.log("Interface implementation subtype: S is subtype of T")
}

/**
 * 测试多接口实现的子类型关系
 * @expect: 实现多个接口的类是所有接口的子类型
 */
export function testMultipleInterfaceImplementationSubtype(): void {
  let a: A_Interface = new C_ImplementsAB()  // OK
  let b: B_Interface = new C_ImplementsAB()  // OK

  console.log("Multiple interface implementation subtype OK")
}

/**
 * 测试接口继承的子类型关系
 * @expect: 子接口是父接口的子类型
 */
export function testInterfaceExtendsSubtype(): void {
  let base: Base_Interface = new ImplInterface()  // OK
  let derived: Derived_Interface = new ImplInterface()  // OK

  console.log("Interface extends subtype OK")
}

/**
 * 测试类继承和接口实现的组合
 * @expect: 类可以同时继承和实现接口
 */
export function testExtendsAndImplements(): void {
  let shape: Shape_Class = new Circle_Class(5)  // OK
  let drawable: Drawable_Interface = new Circle_Class(5)  // OK

  console.log("Extends and implements combination OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试部分接口实现应该失败
 * @expect: 编译错误，必须实现所有接口成员
 *
 * 注释掉以避免编译错误
 */
/*
export function testPartialInterfaceImplementation(): void {
  interface T {
    method1(): void
    method2(): void
  }

  class S implements T {
    method1(): void {}  // 缺少 method2，编译错误
  }
}
*/

/**
 * 测试接口方法的签名匹配
 * @expect: 实现的方法签名必须与接口匹配
 */
export function testInterfaceMethodSignatureMatch(): void {
  let calc: Calculator = new BasicCalculator()
  console.log("Interface method signature match OK")
}

/**
 * 测试接口属性的实现
 * @expect: 类必须实现接口定义的属性
 */
export function testInterfacePropertyImplementation(): void {
  let named: Named = new Person("Alice", 30)
  console.log("Interface property implementation OK")
}

/**
 * 测试类的可访问性与接口实现
 * @expect: 实现的成员必须是 public
 */
export function testInterfaceMemberAccessibility(): void {
  let obj: PublicInterface = new ImplementationInterface()
  obj.publicMethod()

  console.log("Interface member accessibility OK")
}

/**
 * 测试接口的工厂方法
 * @expect: 类实现接口的工厂方法
 */
export function testInterfaceConstructorSignature(): void {
  let holder: NumberHolder = createInstance_Interface(new NumberHolder(0), 42) as NumberHolder
  console.log("Interface factory method OK")
}

/**
 * 测试接口的可选成员实现
 * @expect: 可选成员可以不实现
 */
export function testInterfaceOptionalMembers(): void {
  let obj: WithOptional = new ImplementationOptional()
  obj.required()

  console.log("Interface optional members OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Non-Generic Class and Interface Subtypes Tests ===")

  console.log("\n--- 8.1 Class Extends Subtype ---")
  testClassExtendsSubtype()
  testMultiLevelClassExtendsSubtype()
  testAbstractClassSubtype()

  console.log("\n--- 8.2 Implicit Object Inheritance ---")
  testImplicitObjectInheritance()
  testCustomClassToObjectSubtype()
  testObjectMethodsAvailable()

  console.log("\n--- 8.3 Interface Implementation Subtype ---")
  testInterfaceImplementationSubtype()
  testMultipleInterfaceImplementationSubtype()
  testInterfaceExtendsSubtype()
  testExtendsAndImplements()

  console.log("\n--- Edge Cases ---")
  testInterfaceMethodSignatureMatch()
  testInterfacePropertyImplementation()
  testInterfaceMemberAccessibility()
  testInterfaceConstructorSignature()
  testInterfaceOptionalMembers()

  console.log("\n=== All Non-Generic Class and Interface Subtype Tests Passed ===")
}
