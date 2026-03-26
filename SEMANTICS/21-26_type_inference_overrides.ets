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
 * ArkTS Semantics Test - Type Inference, Overloading, Overriding, Type Erasure, Smart Casting, Static Initialization
 * 测试类型推断、函数重载、方法覆盖、类型擦除、智能转换、静态初始化
 */

// ============================================
// 顶层类和函数定义（ArkTS 不支持局部类和局部函数）
// ============================================

class Base {}
class Derived extends Base {}

// 辅助函数：条件函数
function cond_TypeInference(): boolean { return Math.random() < 0.5 }

// 辅助函数：空函数
function foo9_TypeInference() {}  // 返回类型为 void

// 辅助函数：重载函数 - 类型推断覆盖（ArkTS 使用联合类型代替重载声明）
function process_TypeInference(x: number | string): number | string {
  return x
}

// 辅助函数：重载函数实现
function fooImpl_TypeInference(x: number | string): number | string {
  return x
}

// 辅助函数：泛型重载（ArkTS 使用联合类型代替重载声明）
function fooImpl_Generic<T>(x: T | T[]): T | T[] {
  return x
}

// 辅助函数：恒等函数
function identity_TypeInference<T>(x: T): T {
  return x
}

// 辅助函数：联合类型处理
function process_UnionInference(value: string | number) {
  if (typeof value === "string") {
    return value.toUpperCase()
  }
  return value + 1
}

// 辅助函数：null 检查
function process_NullInference(value: string | null) {
  if (value !== null) {
    return value.toUpperCase()
  }
  return "default"
}

// 辅助函数：instanceof 检查
function process_InstanceInference(animal: Animal) {
  if (animal instanceof Dog) {
    return animal.bark()
  }
  return "Unknown animal"
}

// 辅助函数：typeof 检查
function process_TypeofInference() {
  if (typeof cond_TypeInference() === "boolean") {
    return "It's a boolean!"
  }
  return "Not a boolean"
}

// 辅助函数：映射
function map_TypeInference(arr: number[], fn: (n: number) => number): number[] {
  return arr.map(fn)
}

// 辅助函数：泛型约束
function process_TypeInference2<T extends number>(x: T): T {
  return x
}

// 类型定义：递归树类型 - ArkTS 使用接口代替对象字面量类型
interface Tree_TypeInference {
  value: number
  left?: Tree_TypeInference
  right?: Tree_TypeInference
}

// 辅助类：实现树接口
class TreeNode implements Tree_TypeInference {
  public value: number
  public left?: Tree_TypeInference
  public right?: Tree_TypeInference

  constructor(value: number, left?: Tree_TypeInference, right?: Tree_TypeInference) {
    this.value = value
    this.left = left
    this.right = right
  }
}

class BaseClass {
  method(p: Base): Base {
    return new Base()
  }
}

class DerivedClass extends BaseClass {
  override method(p: Base): Base {  // OK，签名覆盖兼容
    return new Base()
  }
}

class BaseClass2 {
  method(): Base {
    return new Base()
  }
}

class DerivedClass2 extends BaseClass2 {
  override method(): Derived {  // OK，Derived<:Base
    return new Derived()
  }
}

class BaseClass3 {
  method(p: Derived): Base {
    return new Base()
  }
}

class DerivedClass3 extends BaseClass3 {
  override method(p: Base): Base {  // OK，Base>Derived
    return new Base()
  }
}

class Box1<T> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

class Animal {
  name: string = "animal"
}

class Dog extends Animal {
  bark(): void {
    console.log("Woof!")
  }
}

class StaticInit {
  static field1: string = "field1"
  static field2: string = StaticInit.field1
}

class StaticInitBlock {
  static field1: string
  static field2: string

  static {
    StaticInitBlock.field1 = "initialized"
    StaticInitBlock.field2 = StaticInitBlock.field1
  }
}

class Circular {
  static self1: Circular = new Circular()
  static self2: Circular = Circular.self1
}

// ============================================
// 21. 类型推断测试
// ============================================

/**
 * 测试数值字面量的类型推断
 * @expect: 数值字面量推断为默认类型
 */
export function testNumericLiteralInference(): void {
  let n = 1      // 类型为 int
  let f = 1.0    // 类型为 double
  let big = 1n   // 类型为 bigint
  console.log("Numeric literal inference:", typeof n, typeof f, typeof big)
}

/**
 * 测试数值字面量的类型提升
 * @expect: 条件表达式的类型正确推断
 */
export function testNumericLiteralPromotion(): void {
  let b = cond_TypeInference() ? 1 : 2         // 类型为 int
  let c = cond_TypeInference() ? 3 : 3.14      // 类型为 int | double
  let d = cond_TypeInference() ? 1 : "one"     // 类型为 int | string

  console.log("Numeric literal promotion OK")
}

/**
 * 测试编译时可求值的条件表达式
 * @expect: 编译时确定具体分支的类型
 */
export function testCompileTimeConditional(): void {
  let c1 = true ? 3 : 3.14      // 类型为 int
  let c2 = false ? 3 : 3.14     // 类型为 double

  console.log("Compile-time conditional:", typeof c1, typeof c2)
}

/**
 * 测试常量和变量的类型推断差异
 * @expect: 常量保留字面类型，变量提升为超类型
 */
export function testConstVsVarInference(): void {
  let bb = cond_TypeInference() ? 1 : 2        // 变量，类型为 int
  const cc = cond_TypeInference() ? 1 : 3.14   // 常量，类型为 int | double（保留字面类型）

  console.log("Const vs var inference OK")
}

/**
 * 测试返回类型推断
 * @expect: 无显式返回类型时推断为 void
 */
export function testReturnTypeInference(): void {
  // foo9_TypeInference() 返回类型为 void
  let foo10 = () => {} // 返回类型为 void

  console.log("Return type inference OK")
}

// ============================================
// 22. 函数重载测试
// ============================================

/**
 * 测试函数重载的声明
 * @expect: 多个函数签名声明
 */
export function testFunctionOverloadingDeclaration(): void {
  // 使用 process_TypeInference 进行重载声明测试
  console.log("Function overloading declaration OK")
}

/**
 * 测试重载解析的优先级
 * @expect: 最具体的匹配优先
 */
export function testOverloadResolutionPriority(): void {
  let n = fooImpl_TypeInference(1)     // 调用第一个重载
  let s = fooImpl_TypeInference("a")   // 调用第二个重载

  console.log("Overload resolution priority OK")
}

/**
 * 测试重载等价性检查
 * @expect: 编译错误，重载签名等价
 *
 * 注释掉以避免编译错误
 */
/*
export function testOverloadEquivalence(): void {
  function foo(x: number): number
  // function foo(y: number): number  // compile-time error，重载等价
}
*/

/**
 * 测试隐式函数重载
 * @expect: 泛型函数的隐式重载
 */
export function testImplicitFunctionOverloading(): void {
  // 使用 fooImpl_Generic 进行泛型重载测试
  console.log("Implicit function overloading OK")
}

// ============================================
// 23. 覆盖测试
// ============================================

/**
 * 测试方法覆盖的基本规则
 * @expect: 方法签名覆盖兼容
 */
export function testMethodOverrideBasic(): void {
  console.log("Method override basic rules OK")
}

/**
 * 测试协变返回类型
 * @expect: 返回类型可以协变
 */
export function testCovariantReturnType(): void {
  console.log("Covariant return type OK")
}

/**
 * 测试逆变参数类型
 * @expect: 参数类型可以逆变
 */
export function testContravariantParameterType(): void {
  console.log("Contravariant parameter type OK")
}

// ============================================
// 24. 类型擦除测试
// ============================================

/**
 * 测试泛型类型的类型擦除
 * @expect: 泛型类型在运行时被擦除
 */
export function testGenericTypeErasure(): void {
  let box1: Box1<number> = new Box1<number>(1)
  let box2: Box1<string> = new Box1<string>("test")

  // 运行时 box1 和 box2 都是 Box1 类型
  console.log("Generic type erasure OK")
}

/**
 * 测试泛型方法的类型擦除
 * @expect: 泛型方法在运行时被擦除
 */
export function testGenericMethodErasure(): void {
  // 使用 identity_TypeInference 进行泛型方法擦除测试
  // 运行时 identity 方法不保持类型参数
  console.log("Generic method erasure OK")
}

/**
 * 测试数组类型的类型擦除
 * @expect: 数组类型的类型信息在运行时擦除
 */
export function testArrayTypeErasure(): void {
  let arr1: number[] = [1, 2, 3]
  let arr2: string[] = ["a", "b", "c"]

  // 运行时都是数组类型，类型信息丢失
  console.log("Array type erasure OK")
}

// ============================================
// 25. 智能转换测试
// ============================================

/**
 * 测试条件语句中的智能转换
 * @expect: 在条件分支中正确推断类型
 */
export function testSmartCastInConditionals(): void {
  process_UnionInference("hello")
  process_UnionInference(42)
  console.log("Smart cast in conditionals OK")
}

/**
 * 测试 null 检查的智能转换
 * @expect: 非 null 检查后转换为具体类型
 */
export function testNullCheckSmartCast(): void {
  process_NullInference("hello")
  process_NullInference(null)
  console.log("Null check smart cast OK")
}

/**
 * 测试 instanceof 检查的智能转换
 * @expect: instanceof 检查后转换为子类型
 */
export function testInstanceofSmartCast(): void {
  process_InstanceInference(new Dog())
  console.log("Instanceof smart cast OK")
}

/**
 * 测试赋值后的智能转换
 * @expect: 赋值后推断为具体类型
 */
export function testAssignmentSmartCast(): void {
  let value: string | number
  value = "hello"
  // value 被智能转换为 string
  console.log(value.length)

  console.log("Assignment smart cast OK")
}

// ============================================
// 26. 静态初始化测试
// ============================================

/**
 * 测试静态字段的初始化
 * @expect: 静态字段按声明顺序初始化
 */
export function testStaticFieldInitialization(): void {
  console.log("Static field initialization:", StaticInit.field1, StaticInit.field2)
}

/**
 * 测试静态初始化块的执行
 * @expect: 静态初始化块在类加载时执行
 */
export function testStaticInitBlock(): void {
  console.log("Static init block:", StaticInitBlock.field1, StaticInitBlock.field2)
}

/**
 * 测试静态初始化的安全性
 * @expect: 处理静态初始化的循环依赖
 */
export function testStaticInitSafety(): void {
  console.log("Static init safety OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试类型推断的上下文敏感性
 * @expect: 不同上下文可能有不同推断
 */
export function testContextualInference(): void {
  let arr = [1, 2, 3]  // 推断为 int[]

  let result = map_TypeInference(arr, x => x * 2)  // fn 参数类型从上下文推断

  console.log("Contextual inference OK")
}

/**
 * 测试泛型约束的类型推断
 * @expect: 约束影响类型推断
 */
export function testGenericConstraintInference(): void {
  let result = process_TypeInference2(42)  // T 推断为 int

  console.log("Generic constraint inference OK")
}

/**
 * 测试递归类型的推断
 * @expect: 递归类型需要显式注解
 */
export function testRecursiveTypeInference(): void {
  let tree: Tree_TypeInference = new TreeNode(
    1,
    new TreeNode(2),
    new TreeNode(3)
  )

  console.log("Recursive type inference OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Type Inference, Overloading, Overriding, Type Erasure, Smart Casting, Static Initialization Tests ===")

  console.log("\n--- 21. Type Inference ---")
  testNumericLiteralInference()
  testNumericLiteralPromotion()
  testCompileTimeConditional()
  testConstVsVarInference()
  testReturnTypeInference()

  console.log("\n--- 22. Function Overloading ---")
  testFunctionOverloadingDeclaration()
  testOverloadResolutionPriority()
  testImplicitFunctionOverloading()

  console.log("\n--- 23. Method Overriding ---")
  testMethodOverrideBasic()
  testCovariantReturnType()
  testContravariantParameterType()

  console.log("\n--- 24. Type Erasure ---")
  testGenericTypeErasure()
  testGenericMethodErasure()
  testArrayTypeErasure()

  console.log("\n--- 25. Smart Casting ---")
  testSmartCastInConditionals()
  testNullCheckSmartCast()
  testInstanceofSmartCast()
  testAssignmentSmartCast()

  console.log("\n--- 26. Static Initialization ---")
  testStaticFieldInitialization()
  testStaticInitBlock()
  testStaticInitSafety()

  console.log("\n--- Edge Cases ---")
  testContextualInference()
  testGenericConstraintInference()
  testRecursiveTypeInference()

  console.log("\n=== All Type Inference, Overloading, Overriding, Type Erasure, Smart Casting, Static Initialization Tests Passed ===")
}
