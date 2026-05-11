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

enum BasicColor {
  Red,
  Green,
  Blue
}

enum TrailingCommaEnum {
  A,
  B,
}

enum EmptyEnum {}

enum DuplicateValueEnum {
  First = 1,
  Second = 1,
  Third = 1
}

enum DefaultColorEnum {
  Red,
  Green,
  Blue,
  Default = Red
}

enum QualifiedAccessEnum {
  Red,
  Green
}

enum AutoIntEnum {
  A,
  B
}

enum PartialIntEnum {
  A = 5,
  B,
  C = 9
}

enum NumericInitEnum {
  A = 1,
  B = 2,
  C = 3
}

enum StringInitEnum {
  A = 'a',
  B = 'b'
}

enum ByteBaseEnum: byte {
  A = 0,
  B = 1
}

enum ShortBaseEnum: short {
  A = 0,
  B = 1
}

enum IntBaseEnum: int {
  A = 0,
  B = 1
}

enum LongBaseEnum: long {
  A = 0,
  B = 1
}

enum FloatBaseEnum: float {
  A = 1.0f,
  B = 2.0f
}

enum DoubleBaseEnum: double {
  A = 1.0,
  B = 2.5
}

enum Status: string {
  Ready = 'ready',
  Running = 'running'
}

enum AllImplicitEnum {
  A,
  B,
  C
}

enum ExplicitThenImplicitEnum {
  A = 10,
  B,
  C
}

enum ResetChainEnum {
  A,
  B = 100,
  C,
  D = 7,
  F
}

enum ConstExprEnum {
  A = 1 + 2,
  B = 1 << 3
}

enum AssignToIntEnum {
  A,
  B
}

enum AssignToDoubleEnum {
  A,
  B
}

enum AssignToUnionEnum {
  A,
  B
}

enum StringAssignEnum: string {
  A = 'a',
  B = 'b'
}

enum StringUnionEnum: string {
  A = 'a',
  B = 'b'
}

enum NumericContextEnum {
  A,
  B
}

enum NumericRelationalEnum {
  A,
  B
}

enum StringRelationalEnum: string {
  A = 'aa',
  B = 'bb'
}

enum EqualityEnum {
  A,
  B
}

export enum ExportedColorEnum {
  Red,
  Green
}

export default function EnumerationPositiveTest() {
  describe('EnumerationPositiveTest', (): void => {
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
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_0100
     * @tc.name EnumerationPositiveCase001
     * @tc.desc convert ENUM_PASS_001 basic enum declaration
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase001', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let current: BasicColor = BasicColor.Green
      let asInt: int = current
      expect(asInt).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_0200
     * @tc.name EnumerationPositiveCase002
     * @tc.desc convert ENUM_PASS_002 trailing comma member list
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase002', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let value: TrailingCommaEnum = TrailingCommaEnum.B
      let raw: int = value
      expect(raw).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_0300
     * @tc.name EnumerationPositiveCase003
     * @tc.desc convert ENUM_PASS_003 empty enum
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase003', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let typeOnly: EmptyEnum | null = null
      expect(typeOnly == null).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_0400
     * @tc.name EnumerationPositiveCase004
     * @tc.desc convert ENUM_PASS_004 duplicate member values allowed
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase004', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let first: int = DuplicateValueEnum.First
      let second: int = DuplicateValueEnum.Second
      expect(first).assertEqual(1)
      expect(second).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_0500
     * @tc.name EnumerationPositiveCase005
     * @tc.desc convert ENUM_PASS_005 initializer can use unqualified member
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase005', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let defaultColor: int = DefaultColorEnum.Default
      expect(defaultColor).assertEqual(0)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_0600
     * @tc.name EnumerationPositiveCase006
     * @tc.desc convert ENUM_PASS_006 qualified member access
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase006', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let chosen: QualifiedAccessEnum = QualifiedAccessEnum.Red
      let raw: int = chosen
      expect(raw).assertEqual(0)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_0700
     * @tc.name EnumerationPositiveCase007
     * @tc.desc convert ENUM_PASS_007 infer int with implicit members
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase007', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let av: int = AutoIntEnum.A
      let bv: int = AutoIntEnum.B
      expect(av).assertEqual(0)
      expect(bv).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_0800
     * @tc.name EnumerationPositiveCase008
     * @tc.desc convert ENUM_PASS_008 partial explicit members still infer int
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase008', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      expect(PartialIntEnum.A as int).assertEqual(5)
      expect(PartialIntEnum.B as int).assertEqual(6)
      expect(PartialIntEnum.C as int).assertEqual(9)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_0900
     * @tc.name EnumerationPositiveCase009
     * @tc.desc convert ENUM_PASS_009 all numeric initializers infer int
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase009', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let sum: int = NumericInitEnum.A + NumericInitEnum.B + NumericInitEnum.C
      expect(sum).assertEqual(6)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_1000
     * @tc.name EnumerationPositiveCase010
     * @tc.desc convert ENUM_PASS_010 all string initializers infer string
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase010', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      expect(StringInitEnum.A).assertEqual('a')
      expect(StringInitEnum.B).assertEqual('b')
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_1100
     * @tc.name EnumerationPositiveCase011
     * @tc.desc convert ENUM_PASS_011 explicit byte base type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase011', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let raw: byte = ByteBaseEnum.B
      expect(raw).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_1200
     * @tc.name EnumerationPositiveCase012
     * @tc.desc convert ENUM_PASS_012 explicit short base type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase012', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let raw: short = ShortBaseEnum.B
      expect(raw).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_1300
     * @tc.name EnumerationPositiveCase013
     * @tc.desc convert ENUM_PASS_013 explicit int base type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase013', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let raw: int = IntBaseEnum.B
      expect(raw).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_1400
     * @tc.name EnumerationPositiveCase014
     * @tc.desc convert ENUM_PASS_014 explicit long base type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase014', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let raw: long = LongBaseEnum.B
      expect(raw).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_1500
     * @tc.name EnumerationPositiveCase015
     * @tc.desc convert ENUM_PASS_015 explicit float base type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase015', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let raw: float = FloatBaseEnum.B
      expect(raw).assertEqual(2.0f)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_1600
     * @tc.name EnumerationPositiveCase016
     * @tc.desc convert ENUM_PASS_016 explicit double base type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase016', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let raw: double = DoubleBaseEnum.B
      expect(raw).assertEqual(2.5)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_1700
     * @tc.name EnumerationPositiveCase017
     * @tc.desc convert ENUM_PASS_017 explicit string base type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase017', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let s: string = Status.Ready
      expect(s).assertEqual('ready')
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_1800
     * @tc.name EnumerationPositiveCase018
     * @tc.desc convert ENUM_PASS_018 all implicit members increment
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase018', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      expect(AllImplicitEnum.A as int).assertEqual(0)
      expect(AllImplicitEnum.B as int).assertEqual(1)
      expect(AllImplicitEnum.C as int).assertEqual(2)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_1900
     * @tc.name EnumerationPositiveCase019
     * @tc.desc convert ENUM_PASS_019 implicit member after explicit value
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase019', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      expect(ExplicitThenImplicitEnum.A as int).assertEqual(10)
      expect(ExplicitThenImplicitEnum.B as int).assertEqual(11)
      expect(ExplicitThenImplicitEnum.C as int).assertEqual(12)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_2000
     * @tc.name EnumerationPositiveCase020
     * @tc.desc convert ENUM_PASS_020 reset increment chain with explicit values
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase020', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      expect(ResetChainEnum.A as int).assertEqual(0)
      expect(ResetChainEnum.C as int).assertEqual(101)
      expect(ResetChainEnum.F as int).assertEqual(8)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_2100
     * @tc.name EnumerationPositiveCase021
     * @tc.desc convert ENUM_PASS_021 constant expression initializer
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase021', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      expect(ConstExprEnum.A as int).assertEqual(3)
      expect(ConstExprEnum.B as int).assertEqual(8)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_2200
     * @tc.name EnumerationPositiveCase022
     * @tc.desc convert ENUM_PASS_022 numeric enum assign to int
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase022', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let raw: int = AssignToIntEnum.B
      expect(raw).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_2300
     * @tc.name EnumerationPositiveCase023
     * @tc.desc convert ENUM_PASS_023 numeric enum assign to larger numeric type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase023', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let raw: double = AssignToDoubleEnum.B
      expect(raw).assertEqual(1.0)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_2400
     * @tc.name EnumerationPositiveCase024
     * @tc.desc convert ENUM_PASS_024 numeric enum assign to union type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase024', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let value: int | string = AssignToUnionEnum.A
      expect(value == 0).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_2500
     * @tc.name EnumerationPositiveCase025
     * @tc.desc convert ENUM_PASS_025 string enum assign to string
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase025', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let value: string = StringAssignEnum.A
      expect(value).assertEqual('a')
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_2600
     * @tc.name EnumerationPositiveCase026
     * @tc.desc convert ENUM_PASS_026 string enum assign to union type
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase026', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let value: string | int = StringUnionEnum.A
      expect(value == 'a').assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_2700
     * @tc.name EnumerationPositiveCase027
     * @tc.desc convert ENUM_PASS_027 numeric operator context
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase027', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result: int = NumericContextEnum.A + 1
      expect(result).assertEqual(1)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_2800
     * @tc.name EnumerationPositiveCase028
     * @tc.desc convert ENUM_PASS_028 same numeric enum relational comparison
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase028', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result: boolean = NumericRelationalEnum.A < NumericRelationalEnum.B
      expect(result).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_2900
     * @tc.name EnumerationPositiveCase029
     * @tc.desc convert ENUM_PASS_029 same string enum relational comparison
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase029', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result: boolean = StringRelationalEnum.A < StringRelationalEnum.B
      expect(result).assertEqual(true)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_3000
     * @tc.name EnumerationPositiveCase030
     * @tc.desc convert ENUM_PASS_030 same enum equality comparison
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase030', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let result: boolean = EqualityEnum.A == EqualityEnum.B
      expect(result).assertEqual(false)
    });

    /**
     * @tc.number SUB_SPEC_STATIC_ArkTS_ENUM_PASS_3100
     * @tc.name EnumerationPositiveCase031
     * @tc.desc convert ENUM_PASS_031 exported enum qualified access
     * @tc.size MediumTest
     * @tc.type Function
     * @tc.level Level 1
     */
    it('EnumerationPositiveCase031', TestType.FUNCTION | Size.MEDIUMTEST | Level.LEVEL1, (): void => {
      let chosen: ExportedColorEnum = ExportedColorEnum.Red
      let raw: int = chosen
      expect(raw).assertEqual(0)
    });
  });
}
