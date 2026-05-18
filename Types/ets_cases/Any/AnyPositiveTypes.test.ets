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

import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect, TestType, Size, Level } from '../../../../hypium/index';

async function sleep(time: int): Promise<int> {
  return new Promise<int>((resolve, reject) => {
    setTimeout(() => {
      resolve(0);
    }, time);
  });
}

class LocalAnyClass {}

interface IAnyValue {
  value: int
}

class AnyValueImpl implements IAnyValue {
  value: int = 1
}

class AnyFieldHolder {
  value: Any = 1
}

class AnyGetterHolder {
  get value(): Any {
    return 1
  }
}

class ExplicitAnyBox<T extends Any> {
  value: T
  constructor(value: T) {
    this.value = value
  }
}

class ImplicitAnyBox<T> {
  value: T
  constructor(value: T) {
    this.value = value
  }
}

type IntStringTuple = [int, string]
type FunctionReturnAny = ReturnType<Function>
type IntSupplier = () => int

function id<T>(x: T): T {
  return x
}

function idWithAnyConstraint<T extends Any>(x: T): T {
  return x
}

function failNever(): never {
  throw new Error('x')
}

function pickAny(flag: boolean): Any {
  if (flag) {
    return 1
  }
  return 'a'
}

function acceptAny(x: Any): Any {
  return x
}

export default function AnyPositiveTypesTest() {
  describe('AnyPositiveTypesTest', (): void => {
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
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0001
     * @tc.name AnyPositiveCase0001
     * @tc.desc convert ANY_PASS_001 declare variable typed as Any
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('AnyPositiveCase0001', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = 1
      expect(x == 1).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0006
     * @tc.name AnyPositiveCase0006
     * @tc.desc convert ANY_PASS_006 Any accepts int
     */
    it('AnyPositiveCase0006', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = 123
      expect(x == 123).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0007
     * @tc.name AnyPositiveCase0007
     * @tc.desc convert ANY_PASS_007 Any accepts string
     */
    it('AnyPositiveCase0007', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = 'abc'
      expect(x == 'abc').assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0008
     * @tc.name AnyPositiveCase0008
     * @tc.desc convert ANY_PASS_008 Any accepts boolean
     */
    it('AnyPositiveCase0008', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = true
      expect(x == true).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0009
     * @tc.name AnyPositiveCase0009
     * @tc.desc convert ANY_PASS_009 Any accepts double
     */
    it('AnyPositiveCase0009', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = 3.14
      expect(x == 3.14).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0010
     * @tc.name AnyPositiveCase0010
     * @tc.desc convert ANY_PASS_010 Any accepts bigint
     */
    it('AnyPositiveCase0010', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = 123n
      expect(x == 123n).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0011
     * @tc.name AnyPositiveCase0011
     * @tc.desc convert ANY_PASS_011 Any accepts null
     */
    it('AnyPositiveCase0011', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = null
      expect(x == null).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0012
     * @tc.name AnyPositiveCase0012
     * @tc.desc convert ANY_PASS_012 Any accepts undefined
     */
    it('AnyPositiveCase0012', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = undefined
      expect(x === undefined).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0013
     * @tc.name AnyPositiveCase0013
     * @tc.desc convert ANY_PASS_013 Any accepts class instance
     */
    it('AnyPositiveCase0013', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = new LocalAnyClass()
      expect(x instanceof LocalAnyClass).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0014
     * @tc.name AnyPositiveCase0014
     * @tc.desc convert ANY_PASS_014 Any accepts interface implementation
     */
    it('AnyPositiveCase0014', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = new AnyValueImpl()
      let v: IAnyValue = x as IAnyValue
      expect(v.value).assertEqual(1)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0015
     * @tc.name AnyPositiveCase0015
     * @tc.desc convert ANY_PASS_015 Any accepts array
     */
    it('AnyPositiveCase0015', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = [1, 2, 3]
      let arr: int[] = x as int[]
      expect(arr.length).assertEqual(3)
      expect(arr[0]).assertEqual(1)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0016
     * @tc.name AnyPositiveCase0016
     * @tc.desc convert ANY_PASS_016 Any accepts tuple
     */
    it('AnyPositiveCase0016', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let tupleValue: IntStringTuple = [1, 'a']
      let x: Any = tupleValue
      let result: IntStringTuple = x as IntStringTuple
      expect(result[0]).assertEqual(1)
      expect(result[1]).assertEqual('a')
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0017
     * @tc.name AnyPositiveCase0017
     * @tc.desc convert ANY_PASS_017 Any accepts function value
     */
    it('AnyPositiveCase0017', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = (): int => { return 1 }
      let f: IntSupplier = x as IntSupplier
      expect(f()).assertEqual(1)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0018
     * @tc.name AnyPositiveCase0018
     * @tc.desc convert ANY_PASS_018 Object assignable to Any
     */
    it('AnyPositiveCase0018', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let o: Object = 'abc'
      let x: Any = o
      expect(x == 'abc').assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0023
     * @tc.name AnyPositiveCase0023
     * @tc.desc convert ANY_PASS_023 Object toString baseline
     */
    it('AnyPositiveCase0023', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Object = 'abc'
      expect(x.toString()).assertEqual('abc')
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0024
     * @tc.name AnyPositiveCase0024
     * @tc.desc convert ANY_PASS_024 uninitialized Any defaults to undefined
     */
    it('AnyPositiveCase0024', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any
      expect(x === undefined).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0025
     * @tc.name AnyPositiveCase0025
     * @tc.desc convert ANY_PASS_025 never assignable to Any
     */
    it('AnyPositiveCase0025', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let caught: boolean = false
      try {
        let x: Any = failNever()
        expect(x == 0).assertEqual(true)
      } catch (_e) {
        caught = true
      }
      expect(caught).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0026
     * @tc.name AnyPositiveCase0026
     * @tc.desc convert ANY_PASS_026 union assignable to Any
     */
    it('AnyPositiveCase0026', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let u: int | string = 1
      let x: Any = u
      expect(x == 1).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0027
     * @tc.name AnyPositiveCase0027
     * @tc.desc convert ANY_PASS_027 array literal context Any
     */
    it('AnyPositiveCase0027', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = [1, 2, 3]
      let arr: int[] = x as int[]
      expect(arr[2]).assertEqual(3)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0028
     * @tc.name AnyPositiveCase0028
     * @tc.desc convert ANY_PASS_028 array literal context Object
     */
    it('AnyPositiveCase0028', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Object = [1, 2, 3]
      expect(x != null).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0030
     * @tc.name AnyPositiveCase0030
     * @tc.desc convert ANY_PASS_030 unconstrained generic defaults to Any
     */
    it('AnyPositiveCase0030', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      expect(id<int>(1)).assertEqual(1)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0031
     * @tc.name AnyPositiveCase0031
     * @tc.desc convert ANY_PASS_031 explicit extends Any
     */
    it('AnyPositiveCase0031', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      expect(idWithAnyConstraint<int>(1)).assertEqual(1)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0034
     * @tc.name AnyPositiveCase0034
     * @tc.desc convert ANY_PASS_034 Object constraint allows Object members
     */
    it('AnyPositiveCase0034', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      function f<T extends Object>(x: T): string {
        return x.toString()
      }
      expect(f<string>('abc')).assertEqual('abc')
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0035
     * @tc.name AnyPositiveCase0035
     * @tc.desc convert ANY_PASS_035 generic argument null
     */
    it('AnyPositiveCase0035', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: null = id<null>(null)
      expect(x == null).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0036
     * @tc.name AnyPositiveCase0036
     * @tc.desc convert ANY_PASS_036 generic argument undefined
     */
    it('AnyPositiveCase0036', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: undefined = id<undefined>(undefined)
      expect(x === undefined).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0037
     * @tc.name AnyPositiveCase0037
     * @tc.desc convert ANY_PASS_037 ReturnType<Function> is Any
     */
    it('AnyPositiveCase0037', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: FunctionReturnAny = 1
      expect(x == 1).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0038
     * @tc.name AnyPositiveCase0038
     * @tc.desc convert ANY_PASS_038 ReturnType<Function> accepts null
     */
    it('AnyPositiveCase0038', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: FunctionReturnAny = null
      expect(x == null).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0041
     * @tc.name AnyPositiveCase0041
     * @tc.desc convert ANY_PASS_041 NonNullable<Any> accepts non-nullish
     */
    it('AnyPositiveCase0041', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: NonNullable<Any> = 1
      expect(x == 1).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0056
     * @tc.name AnyPositiveCase0056
     * @tc.desc convert ANY_PASS_056 instanceof with Any value
     */
    it('AnyPositiveCase0056', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = new LocalAnyClass()
      expect(x instanceof LocalAnyClass).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0057
     * @tc.name AnyPositiveCase0057
     * @tc.desc convert ANY_PASS_057 typeof Any value
     */
    it('AnyPositiveCase0057', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = 1
      let t: string = typeof x
      expect(t).assertEqual('int')
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0058
     * @tc.name AnyPositiveCase0058
     * @tc.desc convert ANY_PASS_058 typeof Any null
     */
    it('AnyPositiveCase0058', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = null
      let t: string = typeof x
      expect(t).assertEqual('object')
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0059
     * @tc.name AnyPositiveCase0059
     * @tc.desc convert ANY_PASS_059 Any as parameter type
     */
    it('AnyPositiveCase0059', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      expect(acceptAny(1) == 1).assertEqual(true)
      expect(acceptAny('a') == 'a').assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0060
     * @tc.name AnyPositiveCase0060
     * @tc.desc convert ANY_PASS_060 Any as return type
     */
    it('AnyPositiveCase0060', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      expect(pickAny(true) == 1).assertEqual(true)
      expect(pickAny(false) == 'a').assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0061
     * @tc.name AnyPositiveCase0061
     * @tc.desc convert ANY_PASS_061 Any as field type
     */
    it('AnyPositiveCase0061', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let holder: AnyFieldHolder = new AnyFieldHolder()
      expect(holder.value == 1).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0062
     * @tc.name AnyPositiveCase0062
     * @tc.desc convert ANY_PASS_062 Any field reassigned to different type
     */
    it('AnyPositiveCase0062', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let holder: AnyFieldHolder = new AnyFieldHolder()
      holder.value = 'x'
      expect(holder.value == 'x').assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0063
     * @tc.name AnyPositiveCase0063
     * @tc.desc convert ANY_PASS_063 Any array element type
     */
    it('AnyPositiveCase0063', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let arr: Any[] = [1, 'a', null, undefined]
      expect(arr.length).assertEqual(4)
      expect(arr[0] == 1).assertEqual(true)
      expect(arr[1] == 'a').assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0064
     * @tc.name AnyPositiveCase0064
     * @tc.desc convert ANY_PASS_064 Any array accepts mixed values
     */
    it('AnyPositiveCase0064', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let arr: Any[] = [1, 'a', true]
      expect(arr.length).assertEqual(3)
      expect(arr[2] == true).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0065
     * @tc.name AnyPositiveCase0065
     * @tc.desc convert ANY_PASS_065 Any in union
     */
    it('AnyPositiveCase0065', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any | int = 1
      expect(x == 1).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0066
     * @tc.name AnyPositiveCase0066
     * @tc.desc convert ANY_PASS_066 Any holds undefined
     */
    it('AnyPositiveCase0066', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = undefined
      expect(x === undefined).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0067
     * @tc.name AnyPositiveCase0067
     * @tc.desc convert ANY_PASS_067 Any in if truthy
     */
    it('AnyPositiveCase0067', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = 1
      let flag: boolean = false
      if (x) {
        flag = true
      }
      expect(flag).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0068
     * @tc.name AnyPositiveCase0068
     * @tc.desc convert ANY_PASS_068 Any null in if
     */
    it('AnyPositiveCase0068', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = null
      let flag: boolean = true
      if (x) {
        flag = true
      } else {
        flag = false
      }
      expect(flag).assertEqual(false)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0069
     * @tc.name AnyPositiveCase0069
     * @tc.desc convert ANY_PASS_069 Any undefined in if
     */
    it('AnyPositiveCase0069', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: Any = undefined
      let flag: boolean = true
      if (x) {
        flag = true
      } else {
        flag = false
      }
      expect(flag).assertEqual(false)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0070
     * @tc.name AnyPositiveCase0070
     * @tc.desc convert ANY_PASS_070 Any as explicit generic constraint
     */
    it('AnyPositiveCase0070', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let box: ExplicitAnyBox<int> = new ExplicitAnyBox<int>(1)
      expect(box.value).assertEqual(1)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0071
     * @tc.name AnyPositiveCase0071
     * @tc.desc convert ANY_PASS_071 Any as implicit generic constraint
     */
    it('AnyPositiveCase0071', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let box: ImplicitAnyBox<int> = new ImplicitAnyBox<int>(1)
      expect(box.value).assertEqual(1)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0072
     * @tc.name AnyPositiveCase0072
     * @tc.desc convert ANY_PASS_072 function effective type compatibility
     */
    it('AnyPositiveCase0072', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let f: Function = (x: int, y: string): boolean => { return true }
      expect(f != null).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0073
     * @tc.name AnyPositiveCase0073
     * @tc.desc convert ANY_PASS_073 ReturnType<Function> accepts object
     */
    it('AnyPositiveCase0073', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: FunctionReturnAny = new LocalAnyClass()
      expect(x instanceof LocalAnyClass).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0074
     * @tc.name AnyPositiveCase0074
     * @tc.desc convert ANY_PASS_074 ReturnType<Function> accepts undefined
     */
    it('AnyPositiveCase0074', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let x: FunctionReturnAny = undefined
      expect(x === undefined).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0075
     * @tc.name AnyPositiveCase0075
     * @tc.desc convert ANY_PASS_075 NonNullable<Any> filter usage
     */
    it('AnyPositiveCase0075', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      function f(x: NonNullable<Any>): Any {
        return x
      }
      expect(f(1) == 1).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0081
     * @tc.name AnyPositiveCase0081
     * @tc.desc convert ANY_PASS_081 Any equality operator
     */
    it('AnyPositiveCase0081', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: Any = 1
      let r: boolean = a == 1
      expect(r).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0082
     * @tc.name AnyPositiveCase0082
     * @tc.desc convert ANY_PASS_082 Any not equal null
     */
    it('AnyPositiveCase0082', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: Any = 1
      let r: boolean = a != null
      expect(r).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0083
     * @tc.name AnyPositiveCase0083
     * @tc.desc convert ANY_PASS_083 Any strict equality operator
     */
    it('AnyPositiveCase0083', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: Any = 1
      let r: boolean = a === 1
      expect(r).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0086
     * @tc.name AnyPositiveCase0086
     * @tc.desc convert ANY_PASS_086 Any logical and
     */
    it('AnyPositiveCase0086', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: Any = 1
      let r = a && true
      expect(r == true).assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0087
     * @tc.name AnyPositiveCase0087
     * @tc.desc convert ANY_PASS_087 Any logical or
     */
    it('AnyPositiveCase0087', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: Any = null
      let r = a || 'default'
      expect(r == 'default').assertEqual(true)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0088
     * @tc.name AnyPositiveCase0088
     * @tc.desc convert ANY_PASS_088 Any logical not
     */
    it('AnyPositiveCase0088', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: Any = 1
      let r: boolean = !a
      expect(r).assertEqual(false)
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0099
     * @tc.name AnyPositiveCase0099
     * @tc.desc convert ANY_PASS_099 Any explicit cast to string
     */
    it('AnyPositiveCase0099', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: Any = 'x'
      let x: string = a as string
      expect(x).assertEqual('x')
    })

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ANY_0100
     * @tc.name AnyPositiveCase0100
     * @tc.desc convert ANY_PASS_100 Any explicit cast to int
     */
    it('AnyPositiveCase0100', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let a: Any = 1
      let x: int = a as int
      expect(x).assertEqual(1)
    })
  })
}
