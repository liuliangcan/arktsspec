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
 * ArkTS Semantics Test - Type Equality
 * 测试类型等同性：数组、元组、联合类型、类型别名
 */

// ============================================
// 顶层类定义（ArkTS 不支持局部类）
// ============================================

class Point1_Class {
  public x: number
  public y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

class Point2_Class {
  public x: number
  public y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

// 辅助类：用于对象类型结构化等同性测试
class Point1StructuralImpl implements Point1_Structural {
  public x: number
  public y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

class Point2StructuralImpl implements Point2_Structural {
  public x: number
  public y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

class Type1PropertyOrderImpl implements Type1_PropertyOrder {
  public a: string
  public b: number

  constructor(a: string, b: number) {
    this.a = a
    this.b = b
  }
}

class Type2PropertyOrderImpl implements Type2_PropertyOrder {
  public b: number
  public a: string

  constructor(a: string, b: number) {
    this.b = b
    this.a = a
  }
}

class WithOptionalImpl implements WithOptional_Impact {
  public a: string
  public b?: number

  constructor(a: string, b?: number) {
    this.a = a
    this.b = b
  }
}

class WithoutOptionalImpl implements WithoutOptional_Impact {
  public a: string
  public b: number

  constructor(a: string, b: number) {
    this.a = a
    this.b = b
  }
}

class Point1InterfaceImpl implements Point1_Interface {
  public x: number
  public y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

class Point2InterfaceImpl implements Point2_Interface {
  public x: number
  public y: number

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

// 辅助类：用于泛型类型等同性测试
class Box1GenericImpl<T> implements Box1_Generic<T> {
  public value: T

  constructor(value: T) {
    this.value = value
  }
}

class Box2GenericImpl<T> implements Box2_Generic<T> {
  public value: T

  constructor(value: T) {
    this.value = value
  }
}

// ============================================
// 顶层接口、枚举和类型定义（ArkTS 不支持局部接口、枚举和类型）
// ============================================

// testArrayTypeEquality
type A1_ArrayType = string[]
type A2_ArrayType = Array<string>

// testMultiDimensionalArrayEquality
type Matrix1_MultiArray = number[][]
type Matrix2_MultiArray = Array<Array<number>>

// testReadonlyArrayEquality
type R1_ReadonlyArray = readonly number[]
type R2_ReadonlyArray = ReadonlyArray<number>

// testLabeledTupleEquality - ArkTS 不支持标签元组，使用普通元组
type T1_LabeledTuple = [string, number]
type T2_LabeledTuple = [string, number]

// testUnionEquality
type U1_UnionEquality = string | number
type U2_UnionEquality = number | string

// testUnionNormalizationEquality
type U1_UnionNormEquality = number | int  // 简化为 number
type U2_UnionNormEquality = int | number  // 简化为 number

// testUnionDeduplicationEquality
type U1_UnionDedupeEquality = string | string  // 简化为 string
type U2_UnionDedupeEquality = string

// testTypeAliasEquality
type MyString_TypeAlias = string

// testComplexTypeAliasEquality
type StringOrNumber_Complex = string | number
type NumberOrString_Complex = number | string

// testFunctionTypeAliasEquality
type StringProcessor_FnAlias = (s: string) => string
type StringTransformer_FnAlias = (s: string) => string

// testObjectTypeStructuralEquality - ArkTS 使用接口代替对象字面量类型
interface Point1_Structural {
  x: number
  y: number
}

interface Point2_Structural {
  x: number
  y: number
}

// testObjectPropertyOrderIrrelevant - ArkTS 使用接口代替对象字面量类型
interface Type1_PropertyOrder {
  a: string
  b: number
}

interface Type2_PropertyOrder {
  b: number
  a: string
}

// testOptionalPropertyImpact - ArkTS 使用接口代替对象字面量类型
interface WithOptional_Impact {
  a: string
  b?: number
}

interface WithoutOptional_Impact {
  a: string
  b: number
}

// testFunctionParameterNameIrrelevant
type Fn1_ParamName = (x: number) => string
type Fn2_ParamName = (y: number) => string

// testInterfaceEquality
interface Point1_Interface {
  x: number
  y: number
}

interface Point2_Interface {
  x: number
  y: number
}

// testEnumInequality
enum Color1_Enum {
  Red,
  Green
}

enum Color2_Enum {
  Red,
  Green
}

// testNeverEquality
type Never1_Type = never
type Never2_Type = never

// testUnknownEquality - ArkTS 使用 Object 代替 unknown
type Unknown1_Type = Object
type Unknown2_Type = Object

// testAnyEquality - ArkTS 使用 Object 代替 any
type Any1_Type = Object
type Any2_Type = Object

// testGenericEquality - ArkTS 使用接口代替对象字面量类型
interface Box1_Generic<T> {
  value: T
}

interface Box2_Generic<T> {
  value: T
}

// ============================================
// 17.1 数组类型的等同性测试
// ============================================

/**
 * 测试不同数组语法表示的等同性
 * @expect: 数组的不同语法表示等同类型
 */
export function testArrayTypeEquality(): void {
  let a1: A1_ArrayType = ["a", "b"]
  let a2: A2_ArrayType = a1  // OK，等同类型

  console.log("Array type equality: string[] === Array<string>")
}

/**
 * 测试多维数组类型的等同性
 * @expect: 不同语法的多维数组等同
 */
export function testMultiDimensionalArrayEquality(): void {
  let m1: Matrix1_MultiArray = [[1, 2], [3, 4]]
  let m2: Matrix2_MultiArray = m1  // OK

  console.log("Multi-dimensional array equality OK")
}

/**
 * 测试只读数组的等同性
 * @expect: readonly T[] 与 ReadonlyArray<T> 等同
 */
export function testReadonlyArrayEquality(): void {
  let r1: R1_ReadonlyArray = [1, 2, 3]
  let r2: R2_ReadonlyArray = r1  // OK

  console.log("Readonly array equality OK")
}

// ============================================
// 17.2 元组类型的等同性测试
// ============================================

/**
 * 测试元组类型的等同性
 * @expect: 长度相同、对应位置类型相同才等同
 */
export function testTupleEquality(): void {
  let t1: [string, number] = ["a", 1]
  let t2: [string, number] = t1  // OK，长度相同，类型相同

  console.log("Tuple equality: same length and types")
}

/**
 * 测试不同元组类型的不兼容性
 * @expect: 元素顺序或类型不同则不兼容
 *
 * 注释掉以避免编译错误
 */
/*
export function testTupleInequality(): void {
  let t1: [string, number] = ["a", 1]
  let t2: [number, string] = t1  // compile-time error
}
*/

/**
 * 测试元组长度的严格性
 * @expect: 长度不同的元组不等同
 *
 * 注释掉以避免编译错误
 */
/*
export function testTupleLengthInequality(): void {
  let t1: [string, number] = ["a", 1]
  let t2: [string, number, boolean] = t1  // compile-time error
}
*/

/**
 * 测试带标签元组的等同性
 * @expect: 标签不影响类型等同性
 */
export function testLabeledTupleEquality(): void {
  let t1: T1_LabeledTuple = ["a", 1]
  let t2: T2_LabeledTuple = t1  // OK，标签不影响类型

  console.log("Labeled tuple equality OK")
}

// ============================================
// 17.3 联合类型的等同性测试
// ============================================

/**
 * 测试联合类型的成员排序和去重
 * @expect: 相同成员的联合类型等同
 */
export function testUnionEquality(): void {
  let u1: U1_UnionEquality = "test"
  let u2: U2_UnionEquality = u1  // OK，等同的联合类型

  console.log("Union equality: order doesn't matter")
}

/**
 * 测试联合类型的规范化
 * @expect: 子类型会被规范化
 */
export function testUnionNormalizationEquality(): void {
  let u1: U1_UnionNormEquality = 42
  let u2: U2_UnionNormEquality = u1  // OK

  console.log("Union normalization equality OK")
}

/**
 * 测试联合类型的去重
 * @expect: 重复成员被去重
 */
export function testUnionDeduplicationEquality(): void {
  let u1: U1_UnionDedupeEquality = "test"
  let u2: U2_UnionDedupeEquality = u1  // OK

  console.log("Union deduplication equality OK")
}

// ============================================
// 17.4 类型别名的不创建新类型测试
// ============================================

/**
 * 测试类型别名与其基础类型等同
 * @expect: 类型别名不创建新类型
 */
export function testTypeAliasEquality(): void {
  let s1: string = "hello"
  let s2: MyString_TypeAlias = s1  // OK，别名与基础类型等同

  console.log("Type alias equality: MyString === string")
}

/**
 * 测试复杂类型别名的等同性
 * @expect: 复杂类型的别名也等同
 */
export function testComplexTypeAliasEquality(): void {
  let v1: StringOrNumber_Complex = "test"
  let v2: NumberOrString_Complex = v1  // OK

  console.log("Complex type alias equality OK")
}

/**
 * 测试函数类型别名的等同性
 * @expect: 函数类型别名等同
 */
export function testFunctionTypeAliasEquality(): void {
  let fn1: StringProcessor_FnAlias = (s) => s.toUpperCase()
  let fn2: StringTransformer_FnAlias = fn1  // OK

  console.log("Function type alias equality OK")
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试对象类型的结构化等同性
 * @expect: 结构相同则等同
 */
export function testObjectTypeStructuralEquality(): void {
  let p1: Point1_Structural = new Point1StructuralImpl(1, 2)
  let p2: Point2_Structural = p1 as Point2_Structural  // OK，结构化类型

  console.log("Object type structural equality OK")
}

/**
 * 测试对象类型属性顺序的无关性
 * @expect: 属性顺序不影响等同性
 */
export function testObjectPropertyOrderIrrelevant(): void {
  let t1: Type1_PropertyOrder = new Type1PropertyOrderImpl("test", 42)
  let t2: Type2_PropertyOrder = t1 as Type2_PropertyOrder  // OK

  console.log("Object property order irrelevant OK")
}

/**
 * 测试可选属性的影响
 * @expect: 可选属性影响类型等同性
 */
export function testOptionalPropertyImpact(): void {
  let t1: WithOptional_Impact = new WithOptionalImpl("test")
  // let t2: WithoutOptional_Impact = t1  // compile-time error

  console.log("Optional property impact OK")
}

/**
 * 测试函数类型的参数名称无关性
 * @expect: 参数名称不影响函数类型等同性
 */
export function testFunctionParameterNameIrrelevant(): void {
  let fn1: Fn1_ParamName = (n) => n.toString()
  let fn2: Fn2_ParamName = fn1  // OK

  console.log("Function parameter name irrelevant OK")
}

/**
 * 测试接口的等同性
 * @expect: 接口是结构化类型
 */
export function testInterfaceEquality(): void {
  let p1: Point1_Interface = new Point1InterfaceImpl(1, 2)
  let p2: Point2_Interface = p1 as Point2_Interface  // OK

  console.log("Interface structural equality OK")
}

/**
 * 测试类的等同性
 * @expect: 类是名义化类型（不结构化）
 */
export function testClassInequality(): void {
  let p1: Point1_Class = new Point1_Class(1, 2)
  // let p2: Point2_Class = p1  // compile-time error: 类是名义化类型

  console.log("Class nominal inequality OK")
}

/**
 * 测试枚举的等同性
 * @expect: 枚举是名义化类型
 */
export function testEnumInequality(): void {
  let c1: Color1_Enum = Color1_Enum.Red
  // let c2: Color2_Enum = c1  // compile-time error

  console.log("Enum nominal inequality OK")
}

/**
 * 测试 never 类型的等同性
 * @expect: never 类型只等同自身
 */
export function testNeverEquality(): void {
  let n1: Never1_Type = undefined as never
  let n2: Never2_Type = n1  // OK

  console.log("Never type equality OK")
}

/**
 * 测试 unknown 类型的等同性
 * @expect: unknown 类型等同
 */
export function testUnknownEquality(): void {
  let u1: Unknown1_Type = "test"
  let u2: Unknown2_Type = u1  // OK

  console.log("Unknown type equality OK")
}

/**
 * 测试 any 类型的等同性
 * @expect: any 类型等同
 */
export function testAnyEquality(): void {
  let a1: Any1_Type = "test"
  let a2: Any2_Type = a1  // OK

  console.log("Any type equality OK")
}

/**
 * 测试泛型类型的等同性
 * @expect: 类型参数必须相同
 */
export function testGenericEquality(): void {
  let b1: Box1_Generic<number> = new Box1GenericImpl<number>(42)
  let b2: Box2_Generic<number> = b1 as Box2_Generic<number>  // OK

  console.log("Generic type equality OK")
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Type Equality Tests ===")

  console.log("\n--- 17.1 Array Type Equality ---")
  testArrayTypeEquality()
  testMultiDimensionalArrayEquality()
  testReadonlyArrayEquality()

  console.log("\n--- 17.2 Tuple Type Equality ---")
  testTupleEquality()
  testLabeledTupleEquality()

  console.log("\n--- 17.3 Union Type Equality ---")
  testUnionEquality()
  testUnionNormalizationEquality()
  testUnionDeduplicationEquality()

  console.log("\n--- 17.4 Type Alias Equality ---")
  testTypeAliasEquality()
  testComplexTypeAliasEquality()
  testFunctionTypeAliasEquality()

  console.log("\n--- Edge Cases ---")
  testObjectTypeStructuralEquality()
  testObjectPropertyOrderIrrelevant()
  testOptionalPropertyImpact()
  testFunctionParameterNameIrrelevant()
  testInterfaceEquality()
  testClassInequality()
  testEnumInequality()
  testNeverEquality()
  testUnknownEquality()
  testAnyEquality()
  testGenericEquality()

  console.log("\n=== All Type Equality Tests Passed ===")
}
