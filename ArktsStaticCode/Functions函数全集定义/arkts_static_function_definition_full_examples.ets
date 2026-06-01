/*
 * ArkTS static function definition full examples.
 *
 * This file collects positive examples for function-like declarations that can
 * be used as reusable test factors in later parameter/field/return-type tests.
 */

class FunctionFullBase {
  value: int = 1
}

class FunctionFullDerived extends FunctionFullBase {
  extra: int = 2
}

interface FunctionFullNamed {
  name: string
}

function fnNoParamNoReturn(): void {}

function fnRequiredParams(a: int, b: string): string {
  return b + a.toString()
}

function fnOptionalParams(a?: int, b?: string): int {
  if (a == undefined) {
    return 0
  }
  return a
}

function fnDefaultParams(a: int, b: int = 1): int {
  return a + b
}

function fnRestParams(prefix: string, ...items: string[]): string {
  let result: string = prefix
  for (let item of items) {
    result += item
  }
  return result
}

function fnPrimitiveReturn(
  b: byte,
  s: short,
  i: int,
  l: long,
  f: float,
  d: double,
  n: number,
  flag: boolean,
  ch: char,
  text: string,
  big: bigint
): string {
  return text + flag.toString() + ch.toString() + big.toString() +
    b.toString() + s.toString() + i.toString() + l.toString() +
    f.toString() + d.toString() + n.toString()
}

function fnObjectParam(o: Object): Object {
  return o
}

function fnAnyParam(a: Any): Any {
  return a
}

function fnNeverReturn(): never {
  throw new Error('never returns')
}

function fnArrayParam(values: int[]): int {
  let result: int = 0
  for (let value of values) {
    result += value
  }
  return result
}

function fnGenericArrayParam(values: Array<string>): int {
  return values.length
}

function fnReadonlyArrayParam(values: readonly int[]): int {
  return values.length
}

function fnTupleParam(pair: [int, string]): string {
  return pair[1] + pair[0].toString()
}

function fnReadonlyTupleParam(pair: readonly [int, string]): string {
  return pair[1] + pair[0].toString()
}

function fnUnionParam(value: int | string): string {
  if (value instanceof string) {
    return value
  }
  return value.toString()
}

function fnNullishParam(value: string | undefined): string {
  if (value == undefined) {
    return 'undefined'
  }
  return value
}

function fnLiteralParam(value: 'ark'): 'ark' {
  return value
}

function fnFunctionParam(cb: (p: int) => string): string {
  return cb(10)
}

function fnFunctionReturn(): (p: int) => string {
  return (p: int): string => p.toString()
}

function fnGenericIdentity<T>(value: T): T {
  return value
}

function fnGenericConstraint<T extends FunctionFullBase>(value: T): int {
  return value.value
}

function fnGenericDefault<T = int>(value: T): T {
  return value
}

function fnGenericDependent<T, S extends T>(value: S): T {
  return value
}

function fnKeyofParam(key: keyof FunctionFullDerived): string {
  return key
}

function fnUtilityParam(
  partialValue: Partial<FunctionFullNamed>,
  requiredValue: Required<FunctionFullNamed>,
  readonlyValue: Readonly<FunctionFullNamed>,
  recordValue: Record<'a' | 'b', int>,
  nonNullableValue: NonNullable<string | undefined>,
  returnValue: ReturnType<() => int>
): int {
  let nameLength: int = 0
  if (partialValue.name != undefined) {
    nameLength = (partialValue.name as string).length
  }
  return nameLength + requiredValue.name.length + readonlyValue.name.length +
    recordValue['a'] + recordValue['b'] + nonNullableValue.length + returnValue
}

function fnImplicitOverload(p: int): string {
  return 'int:' + p.toString()
}

function fnImplicitOverload(p: string): string {
  return 'string:' + p
}

function fnExplicitOverloadInt(p: int): string {
  return 'explicit-int:' + p.toString()
}

function fnExplicitOverloadString(p: string): string {
  return 'explicit-string:' + p
}

overload fnExplicitOverload { fnExplicitOverloadInt, fnExplicitOverloadString }

function fnThrows(flag: boolean): int {
  if (flag) {
    throw new Error('flag is true')
  }
  return 0
}

async function fnAsyncReturn(value: int): Promise<int> {
  return value
}

class FunctionFullClass {
  instanceValue: int = 1

  instanceMethod(p: int): int {
    return this.instanceValue + p
  }

  static staticMethod(p: string): string {
    return p
  }

  methodWithOptional(p?: int): int {
    if (p == undefined) {
      return 0
    }
    return p
  }

  methodWithRest(...items: int[]): int {
    let result: int = 0
    for (let item of items) {
      result += item
    }
    return result
  }

  genericMethod<T extends Object>(value: T): T {
    return value
  }

  overloadedMethod(p: int): string {
    return 'method-int:' + p.toString()
  }

  overloadedMethod(p: string): string {
    return 'method-string:' + p
  }
}

interface FunctionFullInterface {
  requiredMethod(p: int): string

  defaultMethod(p: string): string {
    return p
  }
}

class FunctionFullInterfaceImpl implements FunctionFullInterface {
  requiredMethod(p: int): string {
    return p.toString()
  }
}

function receiverFunction(this: FunctionFullClass, delta: int): int {
  return this.instanceValue + delta
}

type BinaryFunction = (x: int, y: int) => int
type GenericFunction<T> = (value: T) => T
type ReceiverFunction = (this: FunctionFullClass, delta: int) => int

function fnUseFunctionTypes(binary: BinaryFunction, generic: GenericFunction<string>): string {
  return binary(1, 2).toString() + generic('ok')
}

export function runFunctionDefinitionFullExamples(): boolean {
  arktest.assertEQ(fnRequiredParams(1, 'a'), 'a1')
  arktest.assertEQ(fnOptionalParams(), 0)
  arktest.assertEQ(fnDefaultParams(2), 3)
  arktest.assertEQ(fnRestParams('a', 'b', 'c'), 'abc')
  arktest.assertEQ(fnArrayParam([1, 2, 3]), 6)
  arktest.assertEQ(fnGenericArrayParam(['a', 'b']), 2)
  arktest.assertEQ(fnTupleParam([1, 'a']), 'a1')
  arktest.assertEQ(fnUnionParam('u'), 'u')
  arktest.assertEQ(fnNullishParam(undefined), 'undefined')
  arktest.assertEQ(fnLiteralParam('ark'), 'ark')
  arktest.assertEQ(fnFunctionParam((p: int): string => p.toString()), '10')
  arktest.assertEQ(fnFunctionReturn()(11), '11')
  arktest.assertEQ(fnGenericIdentity<int>(12), 12)
  arktest.assertEQ(fnGenericConstraint<FunctionFullDerived>(new FunctionFullDerived()), 1)
  arktest.assertEQ(fnGenericDefault<int>(13), 13)
  arktest.assertEQ(fnGenericDependent<FunctionFullBase, FunctionFullDerived>(new FunctionFullDerived()).value, 1)
  arktest.assertEQ(fnImplicitOverload(14), 'int:14')
  arktest.assertEQ(fnImplicitOverload('x'), 'string:x')
  arktest.assertEQ(fnExplicitOverload(15), 'explicit-int:15')
  arktest.assertEQ(fnExplicitOverload('y'), 'explicit-string:y')

  let c: FunctionFullClass = new FunctionFullClass()
  arktest.assertEQ(c.instanceMethod(2), 3)
  arktest.assertEQ(FunctionFullClass.staticMethod('s'), 's')
  arktest.assertEQ(c.methodWithOptional(), 0)
  arktest.assertEQ(c.methodWithRest(1, 2, 3), 6)
  arktest.assertEQ(c.genericMethod<string>('g'), 'g')
  arktest.assertEQ(c.overloadedMethod(16), 'method-int:16')
  arktest.assertEQ(c.overloadedMethod('z'), 'method-string:z')
  arktest.assertEQ(receiverFunction(c, 4), 5)
  arktest.assertEQ(c.receiverFunction(5), 6)

  let impl: FunctionFullInterface = new FunctionFullInterfaceImpl()
  arktest.assertEQ(impl.requiredMethod(17), '17')
  arktest.assertEQ(impl.defaultMethod('d'), 'd')

  let binary: BinaryFunction = (x: int, y: int): int => x + y
  let generic: GenericFunction<string> = (value: string): string => value
  arktest.assertEQ(fnUseFunctionTypes(binary, generic), '3ok')

  let recordValue: Record<'a' | 'b', int> = {
    'a': 1,
    'b': 2,
  }
  arktest.assertEQ(
    fnUtilityParam({ name: 'p' }, { name: 'r' }, { name: 'ro' }, recordValue, 'n', 3),
    10
  )
  return true
}
