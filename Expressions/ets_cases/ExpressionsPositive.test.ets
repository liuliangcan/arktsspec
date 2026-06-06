/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
'use static'

import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect, TestType, Size, Level } from '../../../../hypium/index';

async function sleep(time: int): Promise<int> {
  return new Promise<int>((resolve, reject) => {
    setTimeout(() => {
      resolve(0);
    }, time);
  });
}

let order_04: string[] = []
function track_04(s: string): number {
  order_04.push(s)
  return 1
}

let order_05: string[] = []
function track_05(s: string): number {
  order_05.push(s)
  return 1
}

class A_7 {
  tag: string = ""
  constructor(s: string) { this.tag = s }
}
function f_7(s: string): A_7 {
  return new A_7(s)
}

function throwError_08(): number {
  throw new Error("test error")
}

function foo_15(x: number[]): void {}
function bar_15(): string[] {
  return ["a", "b"]
}

class Person_21 {
  name: string = ""
  age: number = 0
}
class Point_21 {
  x: number = 0
  y: number = 0
}

interface IPoint_22 {
  x: number
  y: number
  optional?: string
}

class A_23 { x: number = 0 }
class B_23 { y: string = "" }

interface ICalculator_24 {
  value: number
  add(x: number): void
}

let order_25: string[] = []
function track_25(s: string): number {
  order_25.push(s)
  return 1
}
class Test_25 {
  a: number = 0
  b: number = 0
}

function sum_28(...nums: number[]): number {
  let total: number = 0
  for (let n of nums) {
    total += n
  }
  return total
}

class Person_30 {
  name: string = ""
  age: number = 0
}

class Counter_31 {
  static count: number = 0
}

class Address_32 {
  city: string = ""
}
class Person_32 {
  address: Address_32 = new Address_32()
}

class Person_33 {
  name?: string
}

class Parent_34 {
  protected value: number = 10
}
class Child_34 extends Parent_34 {
  getValue(): number {
    return this.value
  }
}

class Calculator_35 {
  add(a: number, b: number): number {
    return a + b
  }
}

class Math_36 {
  static add(a: number, b: number): number {
    return a + b
  }
}

class Builder_37 {
  private value: string = ""
  add(s: string): Builder_37 {
    this.value += s
    return this
  }
  build(): string {
    return this.value
  }
}

class Service_38 {
  getData(): string {
    return "data"
  }
}

class Container_39 {
  getValue<T>(v: T): T {
    return v
  }
}

function add_40(a: number, b: number): number {
  return a + b
}

// --- 辅助定义（需合并到 Part1 的辅助定义区域）---
// EXPR_PASS_041
function greet_041(name: string): string {
  return "Hello, " + name
}

// EXPR_PASS_043
function identity_043<T>(v: T): T {
  return v
}

// EXPR_PASS_044
function greetOpt_044(name: string, greeting?: string): string {
  return (greeting ?? "Hello") + ", " + name
}

// EXPR_PASS_045
function greetDef_045(name: string, greeting: string = "Hello"): string {
  return greeting + ", " + name
}

// EXPR_PASS_046
function sumRest_046(...nums: number[]): number {
  let total: number = 0
  for (let n of nums) {
    total += n
  }
  return total
}

// EXPR_PASS_049
type R_049 = Record<string, number>
type Keys_049 = "a" | "b"
type R2_049 = Record<Keys_049, number>

// EXPR_PASS_051
class Animal_051 {}
class Dog_051 extends Animal_051 {}

// EXPR_PASS_052
class Animal_052 {
  name: string = ""
}
class Dog_052 extends Animal_052 {
  bark(): void {}
}
function process_052(a: Animal_052): void {
  if (a instanceof Dog_052) {
    a.bark()
  }
}

// EXPR_PASS_055
class Animal_055 {}
class Dog_055 extends Animal_055 {}

// EXPR_PASS_058
class Animal_058 {}
class Dog_058 extends Animal_058 {}
class Cat_058 extends Animal_058 {}

// EXPR_PASS_061
enum Color_061 { Red, Green, Blue }

// EXPR_PASS_063
class Person_063 {
  name?: string
}

// EXPR_PASS_064
class Service_064 {
  getValue(): string | undefined {
    return "value"
  }
}

// --- 辅助定义结束 ---

enum Color_090 { Red, Green, Blue }

class Point_093 {
  x: number = 0
  y: number = 0
}

class Counter_110 {
  private count: number = 0
  increment(): void {
    let f = () => {
      this.count++
    }
    f()
  }
  getCount(): number {
    return this.count
  }
}

class Box_124 {
  value: number = 0
}

function apply_127(f: (n: number) => number, value: number): number {
  return f(value)
}

class Holder_129<T> {
  value: T
  constructor(value: T) {
    this.value = value
  }
}

export default function ExpressionsPositiveTest() {
  describe('ExpressionsPositiveTest', (): void => {
    beforeAll((): void => {
    })

    beforeEach(async (): Promise<void> => {
      await sleep(30);
    })

    afterEach((): void => {
    })

    afterAll((): void => {
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_0100
     * @tc.name ExpressionsPositiveCase001
     * @tc.desc convert EXPR_PASS_001 operator precedence basic
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase001', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 2 + 3 * 4
      expect(a).assertEqual(14)
      let b = (2 + 3) * 4
      expect(b).assertEqual(20)
      let c = 1 < 2 && 3 < 4
      expect(c).assertEqual(true)
      let d: number, e: number
      e = d = 5
      expect(d == 5 && e == 5).assertEqual(true)
      let f = 2 ** 3 ** 2
      expect(f).assertEqual(512)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_0200
     * @tc.name ExpressionsPositiveCase002
     * @tc.desc convert EXPR_PASS_002 operator associativity
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase002', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 10 - 3 - 2
      expect(a).assertEqual(5)
      let b = 100 / 10 / 2
      expect(b).assertEqual(5)
      let x: number, y: number, z: number
      x = y = z = 10
      expect(x == 10 && y == 10 && z == 10).assertEqual(true)
      let c = false ? 1 : true ? 2 : 3
      expect(c).assertEqual(2)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_0300
     * @tc.name ExpressionsPositiveCase003
     * @tc.desc convert EXPR_PASS_003 complex expression
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase003', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result = 1 + 2 * 3 > 5 && 10 / 2 == 5 || false
      expect(result).assertEqual(true)
      let shift = 1 << 2 + 1
      expect(shift).assertEqual(8)
      let bitwise = 5 & 3 | 2
      expect(bitwise).assertEqual(3)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_0400
     * @tc.name ExpressionsPositiveCase004
     * @tc.desc convert EXPR_PASS_004 binary eval order
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase004', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      order_04 = []
      let result = track_04("left") + track_04("right")
      expect(order_04.length).assertEqual(2)
      expect(order_04[0]).assertEqual("left")
      expect(order_04[1]).assertEqual("right")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_0500
     * @tc.name ExpressionsPositiveCase005
     * @tc.desc convert EXPR_PASS_005 ternary eval order
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase005', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      order_05 = []
      let result1 = track_05("cond") ? track_05("true") : track_05("false")
      expect(order_05.length).assertEqual(2)
      expect(order_05[0]).assertEqual("cond")
      expect(order_05[1]).assertEqual("true")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_0600
     * @tc.name ExpressionsPositiveCase006
     * @tc.desc convert EXPR_PASS_006 short circuit eval
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase006', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let evaluated = false
      let result1 = true || (evaluated = true)
      expect(result1).assertEqual(true)
      expect(evaluated).assertEqual(false)

      evaluated = false
      let result2 = false && (evaluated = true)
      expect(result2).assertEqual(false)
      expect(evaluated).assertEqual(false)

      evaluated = false
      let result3 = false || (evaluated = true)
      expect(result3).assertEqual(true)
      expect(evaluated).assertEqual(true)

      evaluated = false
      let result4 = true && (evaluated = true)
      expect(result4).assertEqual(true)
      expect(evaluated).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_0700
     * @tc.name ExpressionsPositiveCase007
     * @tc.desc convert EXPR_PASS_007 assignment eval order
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase007', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result = f_7("left").tag = f_7("middle").tag = f_7("right").tag
      expect(result).assertEqual("right")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_0800
     * @tc.name ExpressionsPositiveCase008
     * @tc.desc convert EXPR_PASS_008 eval exception propagation
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase008', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let executed = false
      try {
        let result = throwError_08() + (executed = true)
      } catch (e) {
        expect(executed).assertEqual(false)
      }
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_0900
     * @tc.name ExpressionsPositiveCase009
     * @tc.desc convert EXPR_PASS_009 numeric literals
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase009', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let int1: int = 42
      let int2: int = 0
      let int3: int = -100
      expect(int1 == 42 && int2 == 0 && int3 == -100).assertEqual(true)
      let float1: float = 3.14
      let float2: number = 2.5e10
      let float3: double = 1.5e-3
      expect(float1 > 3.0f).assertEqual(true)
      expect(float2 > 0).assertEqual(true)
      expect(float3 > 0).assertEqual(true)
      let hex: int = 0xFF
      expect(hex).assertEqual(255)
      let bin: int = 0b1010
      expect(bin).assertEqual(10)
      let oct: int = 0o755
      expect(oct).assertEqual(493)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_1000
     * @tc.name ExpressionsPositiveCase010
     * @tc.desc convert EXPR_PASS_010 string literals
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase010', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let str1: string = "hello"
      let str2: string = 'world'
      expect(str1).assertEqual("hello")
      expect(str2).assertEqual("world")
      let template = `value: ${42}`
      expect(template).assertEqual("value: 42")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_1100
     * @tc.name ExpressionsPositiveCase011
     * @tc.desc convert EXPR_PASS_011 boolean literals
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase011', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let b1: boolean = true
      let b2: boolean = false
      expect(b1).assertEqual(true)
      expect(b2).assertEqual(false)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_1200
     * @tc.name ExpressionsPositiveCase012
     * @tc.desc convert EXPR_PASS_012 null undefined literals
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase012', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let n: null = null
      let u: undefined = undefined
      expect(n).assertEqual(null)
      expect(u).assertEqual(undefined)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_1300
     * @tc.name ExpressionsPositiveCase013
     * @tc.desc convert EXPR_PASS_013 array basic creation
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase013', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let arr1: number[] = [1, 2, 3]
      expect(arr1.length).assertEqual(3)
      expect(arr1[0]).assertEqual(1)
      let arr2: string[] = ["a", "b", "c"]
      expect(arr2.length).assertEqual(3)
      let arr3: boolean[] = [true, false]
      expect(arr3.length).assertEqual(2)
      let arr4: number[] = [1, 2, 3,]
      expect(arr4.length).assertEqual(3)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_1400
     * @tc.name ExpressionsPositiveCase014
     * @tc.desc convert EXPR_PASS_014 array type inference
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase014', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = [1, 2, 3]
      expect(a.length).assertEqual(3)
      let b = [1, 2.5, 3]
      expect(b.length).assertEqual(3)
      let c = ["a", 1, true]
      expect(c.length).assertEqual(3)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_1500
     * @tc.name ExpressionsPositiveCase015
     * @tc.desc convert EXPR_PASS_015 array contextual type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase015', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: number[] = [1, 2, 3]
      expect(a.length).assertEqual(3)
      let b: number[]
      b = [4, 5, 6]
      expect(b[0]).assertEqual(4)
      foo_15([1, 2, 3])
      let r = bar_15()
      expect(r.length).assertEqual(2)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_1600
     * @tc.name ExpressionsPositiveCase016
     * @tc.desc convert EXPR_PASS_016 multidimensional array
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase016', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let matrix: number[][] = [
        [1, 2],
        [3, 4]
      ]
      expect(matrix.length).assertEqual(2)
      expect(matrix[0][0]).assertEqual(1)
      expect(matrix[1][1]).assertEqual(4)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_1700
     * @tc.name ExpressionsPositiveCase017
     * @tc.desc convert EXPR_PASS_017 fixed array
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase017', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let readonly_arr: readonly number[] = [1, 2, 3]
      expect(readonly_arr.length).assertEqual(3)
      expect(readonly_arr[0]).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_1800
     * @tc.name ExpressionsPositiveCase018
     * @tc.desc convert EXPR_PASS_018 tuple type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase018', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let tuple: [number, string] = [1, "hello"]
      expect(tuple[0]).assertEqual(1)
      expect(tuple[1]).assertEqual("hello")
      let tuple2: [int, int, string] = [1, 2, "test"]
      expect(tuple2.length).assertEqual(3)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_1900
     * @tc.name ExpressionsPositiveCase019
     * @tc.desc convert EXPR_PASS_019 value array type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase019', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let value1: ValueArray<int> = [1, 2]
      expect(value1.length).assertEqual(2)
      let value2: ValueArray<double> = [1.0, 2.0]
      expect(value2.length).assertEqual(2)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_2000
     * @tc.name ExpressionsPositiveCase020
     * @tc.desc convert EXPR_PASS_020 array union context
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase020', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let union1: string[] | [int, int] = [1, 2]
      expect(true).assertEqual(true)
      let union2: (number | string)[] | [(number | string), number] = ["a", 2]
      expect(true).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_2100
     * @tc.name ExpressionsPositiveCase021
     * @tc.desc convert EXPR_PASS_021 object literal class
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase021', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let p1: Person_21 = { name: "Alice", age: 25 }
      expect(p1.name).assertEqual("Alice")
      expect(p1.age).assertEqual(25)
      let p2: Person_21 = { name: "Bob", age: 30, }
      expect(p2.name).assertEqual("Bob")
      let origin: Point_21 = {}
      expect(origin.x).assertEqual(0)
      expect(origin.y).assertEqual(0)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_2200
     * @tc.name ExpressionsPositiveCase022
     * @tc.desc convert EXPR_PASS_022 object literal interface
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase022', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let p1: IPoint_22 = { x: 1, y: 2 }
      expect(p1.x == 1 && p1.y == 2).assertEqual(true)
      let p2: IPoint_22 = { x: 1, y: 2, optional: "test" }
      expect(p2.optional).assertEqual("test")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_2300
     * @tc.name ExpressionsPositiveCase023
     * @tc.desc convert EXPR_PASS_023 object literal union context
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase023', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let obj: A_23 | number = { x: 1 }
      expect((obj as A_23).x).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_2400
     * @tc.name ExpressionsPositiveCase024
     * @tc.desc convert EXPR_PASS_024 object literal with method
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase024', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let calc: ICalculator_24 = {
        value: 0,
        add(x: number): void {
          this.value += x
        }
      }
      calc.add(5)
      expect(calc.value).assertEqual(5)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_2500
     * @tc.name ExpressionsPositiveCase025
     * @tc.desc convert EXPR_PASS_025 object literal eval order
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase025', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      order_25 = []
      let t: Test_25 = { a: track_25("first"), b: track_25("second") }
      expect(order_25.length).assertEqual(2)
      expect(order_25[0]).assertEqual("first")
      expect(order_25[1]).assertEqual("second")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_2600
     * @tc.name ExpressionsPositiveCase026
     * @tc.desc convert EXPR_PASS_026 spread array
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase026', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let arr1 = [1, 2, 3]
      let arr2 = [...arr1, 4, 5]
      expect(arr2.length).assertEqual(5)
      expect(arr2[0] == 1 && arr2[4] == 5).assertEqual(true)
      let arr3 = [0, ...arr1]
      expect(arr3[0] == 0 && arr3[1] == 1).assertEqual(true)
      let combined = [...arr1, ...arr2]
      expect(combined.length).assertEqual(8)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_2700
     * @tc.name ExpressionsPositiveCase027
     * @tc.desc convert EXPR_PASS_027 spread tuple
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase027', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let tuple: [number, string] = [1, "a"]
      let expanded = [...tuple, true]
      expect(expanded.length).assertEqual(3)
      expect(expanded[0]).assertEqual(1)
      expect(expanded[1]).assertEqual("a")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_2800
     * @tc.name ExpressionsPositiveCase028
     * @tc.desc convert EXPR_PASS_028 spread function args
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase028', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let nums = [1, 2, 3, 4]
      let result = sum_28(...nums)
      expect(result).assertEqual(10)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_2900
     * @tc.name ExpressionsPositiveCase029
     * @tc.desc convert EXPR_PASS_029 spread readonly array
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase029', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let readonly_arr: readonly number[] = [1, 2, 3]
      let copied = [...readonly_arr]
      expect(copied.length).assertEqual(3)
      expect(copied[0]).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_3000
     * @tc.name ExpressionsPositiveCase030
     * @tc.desc convert EXPR_PASS_030 instance field access
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase030', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let p = new Person_30()
      p.name = "Alice"
      let age = p.age
      expect(p.name).assertEqual("Alice")
      expect(age).assertEqual(0)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_3100
     * @tc.name ExpressionsPositiveCase031
     * @tc.desc convert EXPR_PASS_031 static field access
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase031', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      Counter_31.count = 10
      let c = Counter_31.count
      expect(c).assertEqual(10)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_3200
     * @tc.name ExpressionsPositiveCase032
     * @tc.desc convert EXPR_PASS_032 nested field access
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase032', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let p = new Person_32()
      p.address.city = "Beijing"
      let city = p.address.city
      expect(city).assertEqual("Beijing")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_3300
     * @tc.name ExpressionsPositiveCase033
     * @tc.desc convert EXPR_PASS_033 safe access operator
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase033', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let p: Person_33 | null = null
      let name = p?.name
      expect(name).assertEqual(undefined)
      let p2 = new Person_33()
      let name2 = p2?.name
      expect(name2).assertEqual(undefined)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_3400
     * @tc.name ExpressionsPositiveCase034
     * @tc.desc convert EXPR_PASS_034 parent field access
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase034', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let c = new Child_34()
      expect(c.getValue()).assertEqual(10)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_3500
     * @tc.name ExpressionsPositiveCase035
     * @tc.desc convert EXPR_PASS_035 instance method call
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase035', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let calc = new Calculator_35()
      let result = calc.add(1, 2)
      expect(result).assertEqual(3)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_3600
     * @tc.name ExpressionsPositiveCase036
     * @tc.desc convert EXPR_PASS_036 static method call
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase036', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result = Math_36.add(1, 2)
      expect(result).assertEqual(3)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_3700
     * @tc.name ExpressionsPositiveCase037
     * @tc.desc convert EXPR_PASS_037 chained method call
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase037', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result = new Builder_37().add("a").add("b").build()
      expect(result).assertEqual("ab")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_3800
     * @tc.name ExpressionsPositiveCase038
     * @tc.desc convert EXPR_PASS_038 safe method call
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase038', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let s: Service_38 | null = null
      let data = s?.getData()
      expect(data).assertEqual(undefined)
      let s2 = new Service_38()
      let data2 = s2?.getData()
      expect(data2).assertEqual("data")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_3900
     * @tc.name ExpressionsPositiveCase039
     * @tc.desc convert EXPR_PASS_039 generic method call
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase039', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let c = new Container_39()
      let num = c.getValue<number>(42)
      expect(num).assertEqual(42)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_4000
     * @tc.name ExpressionsPositiveCase040
     * @tc.desc convert EXPR_PASS_040 basic function call
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase040', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result = add_40(1, 2)
      expect(result).assertEqual(3)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_4100
     * @tc.name ExpressionsPositiveCase041
     * @tc.desc convert EXPR_PASS_041 function reference call
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase041', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let f = greet_041
      let message = f("World")
      expect(message).assertEqual("Hello, World")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_4200
     * @tc.name ExpressionsPositiveCase042
     * @tc.desc convert EXPR_PASS_042 lambda call
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase042', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let add = (a: number, b: number): number => a + b
      let result = add(1, 2)
      expect(result).assertEqual(3)
      let immediate = ((x: number) => x * 2)(5)
      expect(immediate).assertEqual(10)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_4300
     * @tc.name ExpressionsPositiveCase043
     * @tc.desc convert EXPR_PASS_043 generic function call
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase043', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let num = identity_043<number>(42)
      expect(num).assertEqual(42)
      let str = identity_043<string>("hello")
      expect(str).assertEqual("hello")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_4400
     * @tc.name ExpressionsPositiveCase044
     * @tc.desc convert EXPR_PASS_044 optional parameter
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase044', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let r1 = greetOpt_044("Alice")
      expect(r1).assertEqual("Hello, Alice")
      let r2 = greetOpt_044("Bob", "Hi")
      expect(r2).assertEqual("Hi, Bob")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_4500
     * @tc.name ExpressionsPositiveCase045
     * @tc.desc convert EXPR_PASS_045 default parameter
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase045', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let r1 = greetDef_045("Alice")
      expect(r1).assertEqual("Hello, Alice")
      let r2 = greetDef_045("Bob", "Hi")
      expect(r2).assertEqual("Hi, Bob")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_4600
     * @tc.name ExpressionsPositiveCase046
     * @tc.desc convert EXPR_PASS_046 rest parameter
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase046', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result = sumRest_046(1, 2, 3, 4)
      expect(result).assertEqual(10)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_4700
     * @tc.name ExpressionsPositiveCase047
     * @tc.desc convert EXPR_PASS_047 array index
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase047', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let arr = [1, 2, 3, 4, 5]
      let first = arr[0]
      expect(first).assertEqual(1)
      let last = arr[arr.length - 1]
      expect(last).assertEqual(5)
      arr[2] = 10
      expect(arr[2]).assertEqual(10)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_4800
     * @tc.name ExpressionsPositiveCase048
     * @tc.desc convert EXPR_PASS_048 string index
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase048', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let str = "hello"
      let first = str[0]
      expect(first).assertEqual("h")
      let last = str[str.length - 1]
      expect(last).assertEqual("o")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_4900
     * @tc.name ExpressionsPositiveCase049
     * @tc.desc convert EXPR_PASS_049 record index
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase049', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let r: R_049 = { x: 1, y: 2 }
      let val = r["x"]
      expect(val).assertEqual(1)
      let r2: R2_049 = { a: 1, b: 2 }
      let a = r2["a"]
      expect(a).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_5000
     * @tc.name ExpressionsPositiveCase050
     * @tc.desc convert EXPR_PASS_050 safe index
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase050', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let arr: number[] | null = null
      let val = arr?.[0]
      expect(val == undefined).assertEqual(true)
      let str: string | undefined = undefined
      let char = str?.[0]
      expect(char == undefined).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_5100
     * @tc.name ExpressionsPositiveCase051
     * @tc.desc convert EXPR_PASS_051 basic instanceof
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase051', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let d = new Dog_051()
      let isAnimal = d instanceof Animal_051
      expect(isAnimal).assertEqual(true)
      let isDog = d instanceof Dog_051
      expect(isDog).assertEqual(true)
      let a = new Animal_051()
      let isDog2 = a instanceof Dog_051
      expect(isDog2).assertEqual(false)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_5200
     * @tc.name ExpressionsPositiveCase052
     * @tc.desc convert EXPR_PASS_052 instanceof smart cast
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase052', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let d = new Dog_052()
      process_052(d)
      expect(true).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_5300
     * @tc.name ExpressionsPositiveCase053
     * @tc.desc convert EXPR_PASS_053 null check narrowing
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase053', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let v: string | null = null
      if (v !== null) {
        expect(v.length >= 0).assertEqual(true)
      } else {
        expect(v == null).assertEqual(true)
      }
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_5400
     * @tc.name ExpressionsPositiveCase054
     * @tc.desc convert EXPR_PASS_054 basic type cast
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase054', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 42 as number
      expect(a).assertEqual(42)
      let b = "hello" as string
      expect(b).assertEqual("hello")
      let c = true as boolean
      expect(c).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_5500
     * @tc.name ExpressionsPositiveCase055
     * @tc.desc convert EXPR_PASS_055 upcast
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase055', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let d = new Dog_055()
      let a = d as Animal_055
      expect(a instanceof Animal_055).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_5600
     * @tc.name ExpressionsPositiveCase056
     * @tc.desc convert EXPR_PASS_056 union type cast
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase056', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let v: string | number = "hello"
      let s = v as string
      expect(s).assertEqual("hello")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_5700
     * @tc.name ExpressionsPositiveCase057
     * @tc.desc convert EXPR_PASS_057 literal type cast
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase057', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let arr = [1, 2, 3] as number[]
      expect(arr.length).assertEqual(3)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_5800
     * @tc.name ExpressionsPositiveCase058
     * @tc.desc convert EXPR_PASS_058 runtime cast failure
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase058', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: Animal_058 = new Cat_058()
      try {
        let d = a as Dog_058
        expect(false).assertEqual(true)
      } catch (e) {
        expect(true).assertEqual(true)
      }
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_5900
     * @tc.name ExpressionsPositiveCase059
     * @tc.desc convert EXPR_PASS_059 basic typeof
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase059', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let str = typeof "hello"
      expect(str).assertEqual("string")
      let num = typeof 42
      expect(num).assertEqual("number")
      let bool = typeof true
      expect(bool).assertEqual("boolean")
      let undef = typeof undefined
      expect(undef).assertEqual("undefined")
      let obj = typeof {}
      expect(obj).assertEqual("object")
      let func = typeof (() => {})
      expect(func).assertEqual("function")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_6000
     * @tc.name ExpressionsPositiveCase060
     * @tc.desc convert EXPR_PASS_060 numeric subtype typeof
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase060', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let b = typeof (1 as byte)
      expect(b == "byte" || b == "number").assertEqual(true)
      let s = typeof (1 as short)
      expect(s == "short" || s == "number").assertEqual(true)
      let i = typeof (1 as int)
      expect(i == "int" || i == "number").assertEqual(true)
      let f = typeof (1 as float)
      expect(f == "float" || f == "number").assertEqual(true)
      let d = typeof (1 as double)
      expect(d == "double" || d == "number").assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_6100
     * @tc.name ExpressionsPositiveCase061
     * @tc.desc convert EXPR_PASS_061 enum typeof
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase061', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let c = typeof Color_061.Red
      expect(c != null).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_6200
     * @tc.name ExpressionsPositiveCase062
     * @tc.desc convert EXPR_PASS_062 basic nonnull assertion
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase062', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let v: string | null = "hello"
      let s: string = v!
      expect(s).assertEqual("hello")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_6300
     * @tc.name ExpressionsPositiveCase063
     * @tc.desc convert EXPR_PASS_063 chained nonnull
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase063', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let p: Person_063 | null = new Person_063()
      p!.name = "Alice"
      let name = p!.name!
      expect(name).assertEqual("Alice")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_6400
     * @tc.name ExpressionsPositiveCase064
     * @tc.desc convert EXPR_PASS_064 optional chain nonnull
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase064', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let s: Service_064 | null = new Service_064()
      let v = s!.getValue()!
      expect(v).assertEqual("value")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_6500
     * @tc.name ExpressionsPositiveCase065
     * @tc.desc convert EXPR_PASS_065 nonnull on null
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase065', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let v: string | null = null
      try {
        let s = v!
        expect(false).assertEqual(true)
      } catch (e) {
        expect(true).assertEqual(true)
      }
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_6600
     * @tc.name ExpressionsPositiveCase066
     * @tc.desc convert EXPR_PASS_066 nonnull on undefined
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase066', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let v: string | undefined = undefined
      try {
        let s = v!
        expect(false).assertEqual(true)
      } catch (e) {
        expect(true).assertEqual(true)
      }
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_6700
     * @tc.name ExpressionsPositiveCase067
     * @tc.desc convert EXPR_PASS_067 basic nullish coalescing
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase067', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = null ?? "default"
      expect(a).assertEqual("default")
      let b = undefined ?? "default"
      expect(b).assertEqual("default")
      let c = "value" ?? "default"
      expect(c).assertEqual("value")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_6800
     * @tc.name ExpressionsPositiveCase068
     * @tc.desc convert EXPR_PASS_068 nullish coalescing type inference
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase068', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: string | null = null
      let result = a ?? "default"
      expect(result).assertEqual("default")
      let b: number | undefined = undefined
      let result2 = b ?? 0
      expect(result2).assertEqual(0)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_6900
     * @tc.name ExpressionsPositiveCase069
     * @tc.desc convert EXPR_PASS_069 nullish coalescing lazy eval
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase069', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let evaluated = false
      let result = "value" ?? (evaluated = true)
      expect(result).assertEqual("value")
      expect(evaluated).assertEqual(false)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_7000
     * @tc.name ExpressionsPositiveCase070
     * @tc.desc convert EXPR_PASS_070 nullish coalescing chain
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase070', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: string | null | undefined = null
      let result = a ?? null ?? "default"
      expect(result).assertEqual("default")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_7100
     * @tc.name ExpressionsPositiveCase071
     * @tc.desc convert EXPR_PASS_071 prefix increment decrement
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase071', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5
      let b = ++a
      expect(a == 6 && b == 6).assertEqual(true)
      let c = 5
      let d = --c
      expect(c == 4 && d == 4).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_7200
     * @tc.name ExpressionsPositiveCase072
     * @tc.desc convert EXPR_PASS_072 postfix increment decrement
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase072', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5
      let b = a++
      expect(a == 6 && b == 5).assertEqual(true)
      let c = 5
      let d = c--
      expect(c == 4 && d == 5).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_7300
     * @tc.name ExpressionsPositiveCase073
     * @tc.desc convert EXPR_PASS_073 unary plus minus
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase073', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5
      let b = +a
      expect(b).assertEqual(5)
      let c = -a
      expect(c).assertEqual(-5)
      let x: byte = 5
      let y = +x
      expect(y).assertEqual(5)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_7400
     * @tc.name ExpressionsPositiveCase074
     * @tc.desc convert EXPR_PASS_074 bitwise not
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase074', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5
      let b = ~a
      expect(b).assertEqual(-6)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_7500
     * @tc.name ExpressionsPositiveCase075
     * @tc.desc convert EXPR_PASS_075 logical not
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase075', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = true
      let b = !a
      expect(b).assertEqual(false)
      let c = false
      let d = !c
      expect(d).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_7600
     * @tc.name ExpressionsPositiveCase076
     * @tc.desc convert EXPR_PASS_076 addition
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase076', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 1 + 2
      expect(a).assertEqual(3)
      let b = 1.5 + 2.5
      expect(b > 3.9 && b < 4.1).assertEqual(true)
      let c = "hello" + " world"
      expect(c).assertEqual("hello world")
      let d = "num: " + 42
      expect(d).assertEqual("num: 42")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_7700
     * @tc.name ExpressionsPositiveCase077
     * @tc.desc convert EXPR_PASS_077 subtraction
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase077', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5 - 3
      expect(a).assertEqual(2)
      let b = 1.5 - 0.5
      expect(b > 0.9 && b < 1.1).assertEqual(true)
      let c = 10 - 3.5
      expect(c > 6.4 && c < 6.6).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_7800
     * @tc.name ExpressionsPositiveCase078
     * @tc.desc convert EXPR_PASS_078 multiplication
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase078', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 3 * 4
      expect(a).assertEqual(12)
      let b = 2.5 * 2
      expect(b > 4.9 && b < 5.1).assertEqual(true)
      let c = -3 * 4
      expect(c).assertEqual(-12)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_7900
     * @tc.name ExpressionsPositiveCase079
     * @tc.desc convert EXPR_PASS_079 division
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase079', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let b = 10.0 / 3
      expect(b > 3.3 && b < 3.4).assertEqual(true)
      let c = 10 / 3.0
      expect(c > 3.3 && c < 3.4).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_8000
     * @tc.name ExpressionsPositiveCase080
     * @tc.desc convert EXPR_PASS_080 modulo
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase080', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 10 % 3
      expect(a).assertEqual(1)
      let b = -10 % 3
      expect(b).assertEqual(-1)
      let c = 10 % -3
      expect(c).assertEqual(1)
      let d = -10.5 % 3
      expect(d > -1.6 && d < -1.4).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_8100
     * @tc.name ExpressionsPositiveCase081
     * @tc.desc convert EXPR_PASS_081 exponentiation
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase081', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 2 ** 3
      expect(a).assertEqual(8)
      let b = 2 ** 0
      expect(b).assertEqual(1)
      let c = 2 ** -1
      expect(c > 0.4 && c < 0.6).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_8200
     * @tc.name ExpressionsPositiveCase082
     * @tc.desc convert EXPR_PASS_082 division by zero int
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase082', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      try {
        let a: int = 10
        let b: int = 0
        let c = a / b
        expect(false).assertEqual(true)
      } catch (e) {
        expect(true).assertEqual(true)
      }
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_8300
     * @tc.name ExpressionsPositiveCase083
     * @tc.desc convert EXPR_PASS_083 bitwise and
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase083', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5 & 3
      expect(a).assertEqual(1)
      let b = 0xFF & 0x0F
      expect(b).assertEqual(15)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_8400
     * @tc.name ExpressionsPositiveCase084
     * @tc.desc convert EXPR_PASS_084 bitwise or
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase084', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5 | 3
      expect(a).assertEqual(7)
      let b = 0xF0 | 0x0F
      expect(b).assertEqual(255)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_8500
     * @tc.name ExpressionsPositiveCase085
     * @tc.desc convert EXPR_PASS_085 bitwise xor
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase085', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5 ^ 3
      expect(a).assertEqual(6)
      let b = 0xFF ^ 0xFF
      expect(b).assertEqual(0)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_8600
     * @tc.name ExpressionsPositiveCase086
     * @tc.desc convert EXPR_PASS_086 left shift
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase086', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 1 << 3
      expect(a).assertEqual(8)
      let b = 1 << 31
      expect(b != 0).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_8700
     * @tc.name ExpressionsPositiveCase087
     * @tc.desc convert EXPR_PASS_087 right shift
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase087', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 8 >> 3
      expect(a).assertEqual(1)
      let b = -8 >> 3
      expect(b).assertEqual(-1)
      let c = -8 >>> 3
      expect(c > 0).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_8800
     * @tc.name ExpressionsPositiveCase088
     * @tc.desc convert EXPR_PASS_088 numeric comparison
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase088', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5 < 10
      expect(a).assertEqual(true)
      let b = 5 > 10
      expect(b).assertEqual(false)
      let c = 5 <= 5
      expect(c).assertEqual(true)
      let d = 5 >= 5
      expect(d).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_8900
     * @tc.name ExpressionsPositiveCase089
     * @tc.desc convert EXPR_PASS_089 string comparison
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase089', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = "a" < "b"
      expect(a).assertEqual(true)
      let b = "abc" < "abd"
      expect(b).assertEqual(true)
      let c = "abc" < "ab"
      expect(c).assertEqual(false)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_9000
     * @tc.name ExpressionsPositiveCase090
     * @tc.desc convert EXPR_PASS_090 enum comparison
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase090', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = Color_90.Red < Color_90.Green
      expect(a).assertEqual(true)
      let b = Color_90.Blue > Color_90.Red
      expect(b).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_9100
     * @tc.name ExpressionsPositiveCase091
     * @tc.desc convert EXPR_PASS_091 basic equality
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase091', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5 == 5
      expect(a).assertEqual(true)
      let b = 5 == 6
      expect(b).assertEqual(false)
      let c = 5 != 5
      expect(c).assertEqual(false)
      let d = 5 != 6
      expect(d).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_9200
     * @tc.name ExpressionsPositiveCase092
     * @tc.desc convert EXPR_PASS_092 strict equality
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase092', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 5 === 5
      expect(a).assertEqual(true)
      let b = null === undefined
      expect(b).assertEqual(false)
      let c = null == undefined
      expect(c).assertEqual(true)
      let d = null === null
      expect(d).assertEqual(true)
      let e = undefined === undefined
      expect(e).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_9300
     * @tc.name ExpressionsPositiveCase093
     * @tc.desc convert EXPR_PASS_093 object equality
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase093', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let p1 = new Point_93()
      let p2 = new Point_93()
      let p3 = p1
      let a = p1 == p2
      expect(a).assertEqual(false)
      let b = p1 == p3
      expect(b).assertEqual(true)
      let c = p1 === p2
      expect(c).assertEqual(false)
      let d = p1 === p3
      expect(d).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_9400
     * @tc.name ExpressionsPositiveCase094
     * @tc.desc convert EXPR_PASS_094 nan comparison
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase094', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let nan = NaN
      let a = nan == nan
      expect(a).assertEqual(false)
      let b = nan === nan
      expect(b).assertEqual(false)
      let c = nan != nan
      expect(c).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_9500
     * @tc.name ExpressionsPositiveCase095
     * @tc.desc convert EXPR_PASS_095 plus minus zero
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase095', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = +0
      let b = -0
      let c = a == b
      expect(c).assertEqual(true)
      let d = a === b
      expect(d).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_9600
     * @tc.name ExpressionsPositiveCase096
     * @tc.desc convert EXPR_PASS_096 logical and
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase096', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = true && true
      expect(a).assertEqual(true)
      let b = true && false
      expect(b).assertEqual(false)
      let c = false && true
      expect(c).assertEqual(false)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_9700
     * @tc.name ExpressionsPositiveCase097
     * @tc.desc convert EXPR_PASS_097 logical or
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase097', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = true || false
      expect(a).assertEqual(true)
      let b = false || true
      expect(b).assertEqual(true)
      let c = false || false
      expect(c).assertEqual(false)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_9800
     * @tc.name ExpressionsPositiveCase098
     * @tc.desc convert EXPR_PASS_098 boolean bitwise
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase098', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = true & false
      expect(a).assertEqual(false)
      let b = true | false
      expect(b).assertEqual(true)
      let c = true ^ false
      expect(c).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_9900
     * @tc.name ExpressionsPositiveCase099
     * @tc.desc convert EXPR_PASS_099 simple assignment
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase099', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: number
      a = 5
      expect(a).assertEqual(5)
      let x: number, y: number, z: number
      x = y = z = 10
      expect(x == 10 && y == 10 && z == 10).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_10000
     * @tc.name ExpressionsPositiveCase100
     * @tc.desc convert EXPR_PASS_100 compound assignment
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase100', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 10
      a += 5
      expect(a).assertEqual(15)
      a -= 3
      expect(a).assertEqual(12)
      a *= 2
      expect(a).assertEqual(24)
      a /= 4
      expect(a).assertEqual(6)
      a %= 4
      expect(a).assertEqual(2)
      let b = 0xF0
      b &= 0x0F
      expect(b).assertEqual(0)
      b |= 0xFF
      expect(b).assertEqual(0xFF)
      b ^= 0xF0
      expect(b).assertEqual(0x0F)
      b <<= 4
      expect(b).assertEqual(0xF0)
      b >>= 4
      expect(b).assertEqual(0x0F)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_10100
     * @tc.name ExpressionsPositiveCase101
     * @tc.desc convert EXPR_PASS_101 nullish coalescing assignment
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase101', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: string | null = null
      a ??= "default"
      expect(a).assertEqual("default")
      let b: string | null = "value"
      b ??= "default"
      expect(b).assertEqual("value")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_10200
     * @tc.name ExpressionsPositiveCase102
     * @tc.desc convert EXPR_PASS_102 array element assignment
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase102', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let arr = [1, 2, 3]
      arr[0] = 10
      expect(arr[0]).assertEqual(10)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_10300
     * @tc.name ExpressionsPositiveCase103
     * @tc.desc convert EXPR_PASS_103 basic ternary
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase103', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = true ? 1 : 2
      expect(a).assertEqual(1)
      let b = false ? 1 : 2
      expect(b).assertEqual(2)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_10400
     * @tc.name ExpressionsPositiveCase104
     * @tc.desc convert EXPR_PASS_104 ternary type inference
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase104', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = true ? 1 : 2
      expect(a).assertEqual(1)
      let b = true ? 1 : 2.5
      expect(b > 0).assertEqual(true)
      let c = true ? "a" : "b"
      expect(c).assertEqual("a")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_10500
     * @tc.name ExpressionsPositiveCase105
     * @tc.desc convert EXPR_PASS_105 nested ternary
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase105', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 1
      let result = a > 0 ? "positive" : a < 0 ? "negative" : "zero"
      expect(result).assertEqual("positive")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_10600
     * @tc.name ExpressionsPositiveCase106
     * @tc.desc convert EXPR_PASS_106 ternary short circuit
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase106', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let evaluated = false
      let result = true ? 1 : (evaluated = true)
      expect(result).assertEqual(1)
      expect(evaluated).assertEqual(false)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_10700
     * @tc.name ExpressionsPositiveCase107
     * @tc.desc convert EXPR_PASS_107 basic lambda
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase107', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let add = (a: number, b: number): number => a + b
      let result = add(1, 2)
      expect(result).assertEqual(3)
      let getVal = (): number => 42
      expect(getVal()).assertEqual(42)
      let log = (s: string): void => {}
      log("test")
      expect(true).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_10800
     * @tc.name ExpressionsPositiveCase108
     * @tc.desc convert EXPR_PASS_108 lambda type inference
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase108', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let add = (a: number, b: number) => a + b
      let result = add(1, 2)
      expect(result).assertEqual(3)
      let isPositive = (n: number) => n > 0
      expect(isPositive(5)).assertEqual(true)
      expect(isPositive(-1)).assertEqual(false)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_10900
     * @tc.name ExpressionsPositiveCase109
     * @tc.desc convert EXPR_PASS_109 lambda capture
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase109', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let multiplier = 2
      let multiply = (x: number): number => x * multiplier
      let result = multiply(5)
      expect(result).assertEqual(10)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_11000
     * @tc.name ExpressionsPositiveCase110
     * @tc.desc convert EXPR_PASS_110 lambda this capture
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase110', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let c = new Counter_110()
      c.increment()
      expect(c.getCount()).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_11100
     * @tc.name ExpressionsPositiveCase111
     * @tc.desc convert EXPR_PASS_111 async lambda
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase111', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let fetchData = async (url: string): Promise<string> => {
        return "data"
      }
      expect(true).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_11200
     * @tc.name ExpressionsPositiveCase112
     * @tc.desc convert EXPR_PASS_112 basic const expression
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase112', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      const a = 10
      const b = 20
      const c = a + b
      expect(c).assertEqual(30)
      const d = 2 * 3 + 4
      expect(d).assertEqual(10)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_11300
     * @tc.name ExpressionsPositiveCase113
     * @tc.desc convert EXPR_PASS_113 arithmetic const
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase113', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      const a = 1 + 2
      expect(a).assertEqual(3)
      const b = 10 - 3
      expect(b).assertEqual(7)
      const c = 4 * 5
      expect(c).assertEqual(20)
      const d = 15 / 3
      expect(d).assertEqual(5)
      const e = 17 % 5
      expect(e).assertEqual(2)
      const f = 2 ** 10
      expect(f).assertEqual(1024)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_11400
     * @tc.name ExpressionsPositiveCase114
     * @tc.desc convert EXPR_PASS_114 bitwise const
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase114', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      const a = 5 & 3
      expect(a).assertEqual(1)
      const b = 5 | 3
      expect(b).assertEqual(7)
      const c = 5 ^ 3
      expect(c).assertEqual(6)
      const d = ~5
      expect(d).assertEqual(-6)
      const e = 1 << 3
      expect(e).assertEqual(8)
      const f = 8 >> 2
      expect(f).assertEqual(2)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_11500
     * @tc.name ExpressionsPositiveCase115
     * @tc.desc convert EXPR_PASS_115 logical const
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase115', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      const a = true && false
      expect(a).assertEqual(false)
      const b = true || false
      expect(b).assertEqual(true)
      const c = !true
      expect(c).assertEqual(false)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_11600
     * @tc.name ExpressionsPositiveCase116
     * @tc.desc convert EXPR_PASS_116 basic string interpolation
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase116', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let name = "Alice"
      let greeting = `Hello, ${name}!`
      expect(greeting).assertEqual("Hello, Alice!")
      let a = 5
      let b = 3
      let expr = `${a} + ${b} = ${a + b}`
      expect(expr).assertEqual("5 + 3 = 8")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_11700
     * @tc.name ExpressionsPositiveCase117
     * @tc.desc convert EXPR_PASS_117 nested string interpolation
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase117', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x = 1
      let y = 2
      let str = `Point(${x}, ${y})`
      expect(str).assertEqual("Point(1, 2)")
      let arr = [1, 2, 3]
      let arrStr = `Array: ${arr.join(", ")}`
      expect(arrStr).assertEqual("Array: 1, 2, 3")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_11800
     * @tc.name ExpressionsPositiveCase118
     * @tc.desc convert EXPR_PASS_118 multiline string
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase118', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let multiLine = `Line 1
Line 2
Line 3`
      expect(multiLine.length > 0).assertEqual(true)
      expect(multiLine.indexOf("Line 2") >= 0).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_11900
     * @tc.name ExpressionsPositiveCase119
     * @tc.desc convert EXPR_PASS_119 escaped template string
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase119', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let escaped = `Backtick: \`, Dollar: \$`
      expect(escaped.indexOf("`") >= 0).assertEqual(true)
      expect(escaped.indexOf("$") >= 0).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_12000
     * @tc.name ExpressionsPositiveCase120
     * @tc.desc convert EXPR_PASS_120 numeric boundary
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase120', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let maxInt = 2147483647
      let minInt = -2147483648
      expect(maxInt).assertEqual(2147483647)
      expect(minInt).assertEqual(-2147483648)
      let inf = 1.0 / 0.0
      expect(inf > 0).assertEqual(true)
      let negInf = -1.0 / 0.0
      expect(negInf < 0).assertEqual(true)
      let nan = 0.0 / 0.0
      expect(nan != nan).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_12100
     * @tc.name ExpressionsPositiveCase121
     * @tc.desc convert EXPR_PASS_121 shift boundary
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase121', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a = 1 << 0
      expect(a).assertEqual(1)
      let b = 1 << 31
      expect(b != 0).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_12200
     * @tc.name ExpressionsPositiveCase122
     * @tc.desc convert EXPR_PASS_122 empty array boundary
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase122', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let arr: number[] = []
      let length = arr.length
      expect(length).assertEqual(0)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_12300
     * @tc.name ExpressionsPositiveCase123
     * @tc.desc convert EXPR_PASS_123 parenthesized nullish logical
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase123', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: string | null = null
      let b = (a ?? "fallback") == "fallback" && true
      expect(b).assertEqual(true)
      let c: string | undefined = "value"
      let d = false || ((c ?? "fallback") == "value")
      expect(d).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_12400
     * @tc.name ExpressionsPositiveCase124
     * @tc.desc convert EXPR_PASS_124 array element reference field update
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase124', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let boxes: Box_124[] = [new Box_124()]
      boxes[0].value = 7
      expect(boxes[0].value).assertEqual(7)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_12500
     * @tc.name ExpressionsPositiveCase125
     * @tc.desc convert EXPR_PASS_125 string index integer subtypes
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase125', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let s: string = "abcd"
      let i: int = 1
      let b: byte = 2
      let sh: short = 3
      expect(s[i]).assertEqual("b")
      expect(s[b]).assertEqual("c")
      expect(s[sh]).assertEqual("d")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_12600
     * @tc.name ExpressionsPositiveCase126
     * @tc.desc convert EXPR_PASS_126 lambda creation no execution
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase126', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let count: number = 0
      let f = (): number => {
        count += 1
        return count
      }
      expect(count).assertEqual(0)
      expect(f()).assertEqual(1)
      expect(count).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_12700
     * @tc.name ExpressionsPositiveCase127
     * @tc.desc convert EXPR_PASS_127 lambda contextual parameter
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase127', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result = apply_127(n => n + 1, 4)
      expect(result).assertEqual(5)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_12800
     * @tc.name ExpressionsPositiveCase128
     * @tc.desc convert EXPR_PASS_128 cast array literal target type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase128', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let values = [1, 2, 3] as number[]
      expect(values[0]).assertEqual(1)
      expect(values.length).assertEqual(3)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_12900
     * @tc.name ExpressionsPositiveCase129
     * @tc.desc convert EXPR_PASS_129 instanceof erased generic type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase129', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let h = new Holder_129<string>("x")
      expect(h instanceof Holder_129).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_13000
     * @tc.name ExpressionsPositiveCase130
     * @tc.desc convert EXPR_PASS_130 safe index present value
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase130', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let arr: number[] | null = [3, 4]
      let value = arr?.[1]
      expect(value).assertEqual(4)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_13100
     * @tc.name ExpressionsPositiveCase131
     * @tc.desc convert EXPR_PASS_131 nonnull result type assignment
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase131', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let maybe: string | undefined = "ready"
      let sure: string = maybe!
      expect(sure).assertEqual("ready")
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_EXPR_PASS_13200
     * @tc.name ExpressionsPositiveCase132
     * @tc.desc convert EXPR_PASS_132 ternary right associative
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('ExpressionsPositiveCase132', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let value = false ? 1 : true ? 2 : 3
      expect(value).assertEqual(2)
    });
  });
}
