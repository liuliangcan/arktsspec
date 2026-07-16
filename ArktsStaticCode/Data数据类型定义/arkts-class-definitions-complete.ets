/**
 * ArkTS static class definition complete examples.
 *
 * Scope:
 * - concrete class, exported class, final class, abstract class
 * - single class inheritance
 * - interface multiple inheritance
 * - class implements one or more interfaces
 * - class extends one superclass and implements multiple interfaces
 * - generic class and generic inheritance
 * - field declarations with representative ArkTS static type factors
 *
 * Note:
 * ArkTS class inheritance is single inheritance. A class cannot extend multiple
 * classes. Use interface multiple inheritance or implements multiple interfaces
 * as the positive test factor for "multiple parent type" scenarios.
 */

enum ClassDefCompleteStatus {
  Ready,
  Done
}

type ClassDefCompleteStringMapper = (value: string) => string
type ClassDefCompleteNumberOrString = int | string
type ClassDefCompleteTuple = [int, string]

interface ClassDefCompleteNamed {
  name: string
}

interface ClassDefCompleteIdentified {
  id: int
}

interface ClassDefCompleteReadable {
  readonly label: string
}

interface ClassDefCompleteWritable {
  value: int
}

interface ClassDefCompleteDefaultMethod {
  format(prefix: string): string {
    return prefix
  }
}

interface ClassDefCompleteMultiParent extends ClassDefCompleteNamed, ClassDefCompleteIdentified {
  active: boolean
}

class ClassDefCompletePoint {
  x: int = 0
  y: int = 0

  constructor(x: int, y: int) {
    this.x = x
    this.y = y
  }

  move(dx: int, dy: int): void {
    this.x += dx
    this.y += dy
  }
}

export class ClassDefCompleteExported {
  value: string = 'exported'
}

final class ClassDefCompleteFinal {
  readonly value: int = 1
}

abstract class ClassDefCompleteAbstractBase {
  abstract compute(value: int): int

  baseValue: int = 10

  getBaseValue(): int {
    return this.baseValue
  }
}

abstract class ClassDefCompleteAbstractFieldBase {
  abstract abstractField: int
}

class ClassDefCompleteConcreteFromAbstract extends ClassDefCompleteAbstractBase {
  compute(value: int): int {
    return value + this.baseValue
  }
}

class ClassDefCompleteConcreteFromAbstractField extends ClassDefCompleteAbstractFieldBase {
  override abstractField: int = 20
}

class ClassDefCompleteBase {
  public publicField: string = 'public'
  protected protectedField: int = 1
  private privateField: int = 2
  static staticField: int = 3
  readonly readonlyField: string = 'readonly'
  lateField!: string

  constructor() {
    this.lateField = 'late'
  }

  getPrivateField(): int {
    return this.privateField
  }

  static getStaticField(): int {
    return ClassDefCompleteBase.staticField
  }

  final stableMethod(): string {
    return 'stable'
  }
}

class ClassDefCompleteSingleDerived extends ClassDefCompleteBase {
  override publicField: string = 'public'
  childField: string = 'child'

  constructor() {
    super()
  }

  readProtected(): int {
    return this.protectedField
  }
}

class ClassDefCompleteMethodBase {
  method(value: int): int {
    return value
  }
}

class ClassDefCompleteMethodOverride extends ClassDefCompleteMethodBase {
  override method(value: int): int {
    return value + 1
  }
}

class ClassDefCompleteImplementsOne implements ClassDefCompleteNamed {
  name: string = 'one'
}

class ClassDefCompleteImplementsMany implements ClassDefCompleteNamed, ClassDefCompleteIdentified, ClassDefCompleteWritable {
  name: string = 'many'
  id: int = 100
  value: int = 200
}

class ClassDefCompleteExtendsAndImplements extends ClassDefCompleteBase implements ClassDefCompleteMultiParent, ClassDefCompleteDefaultMethod {
  name: string = 'extend-implement'
  id: int = 300
  active: boolean = true

  constructor() {
    super()
  }
}

class ClassDefCompletePropertyByField implements ClassDefCompleteReadable {
  readonly label: string = 'label'
}

class ClassDefCompletePropertyByAccessor implements ClassDefCompleteWritable {
  private innerValue: int = 0

  get value(): int {
    return this.innerValue
  }

  set value(v: int) {
    this.innerValue = v
  }
}

class ClassDefCompleteGenericBox<T> {
  item: T

  constructor(item: T) {
    this.item = item
  }

  getItem(): T {
    return this.item
  }
}

class ClassDefCompleteStringBox extends ClassDefCompleteGenericBox<string> {
  constructor(value: string) {
    super(value)
  }
}

class ClassDefCompleteGenericPair<K, V> {
  key: K
  value: V

  constructor(key: K, value: V) {
    this.key = key
    this.value = value
  }
}

class ClassDefCompleteGenericDerived<T> extends ClassDefCompleteGenericBox<T> {
  tag: string = 'generic-derived'

  constructor(item: T) {
    super(item)
  }
}

class ClassDefCompleteFieldTypes {
  byteField: byte = 1
  shortField: short = 2
  intField: int = 3
  longField: long = 4
  floatField: float = 1.5f
  doubleField: double = 2.5
  numberField: number = 3.5
  bigintField: bigint = 123n
  booleanField: boolean = true
  charField: char = c'a'
  stringField: string = 'text'

  nullField: null = null
  undefinedField: undefined = undefined
  nullableStringField: string | null = null
  optionalIntField: int | undefined = undefined
  unionField: ClassDefCompleteNumberOrString = 1

  intArrayField: int[] = [1, 2, 3]
  stringArrayField: string[] = ['a', 'b']
  tupleField: ClassDefCompleteTuple = [1, 'tuple']

  classField: ClassDefCompletePoint = new ClassDefCompletePoint(1, 2)
  interfaceField: ClassDefCompleteNamed = new ClassDefCompleteImplementsOne()
  enumField: ClassDefCompleteStatus = ClassDefCompleteStatus.Ready
  genericField: ClassDefCompleteGenericBox<string> = new ClassDefCompleteGenericBox<string>('box')
  pairField: ClassDefCompleteGenericPair<string, int> = new ClassDefCompleteGenericPair<string, int>('age', 18)
  functionField: ClassDefCompleteStringMapper = (value: string): string => {
    return value
  }
}

class ClassDefCompleteConstructorForms {
  first: int
  second: string

  constructor() {
    this.first = 0
    this.second = 'default'
  }

  constructor(first: int, second: string) {
    this.first = first
    this.second = second
  }
}

class ClassDefCompleteMethodForms {
  instanceMethod(value: int): int {
    return value
  }

  static staticMethod(value: int): int {
    return value
  }

  get value(): int {
    return 1
  }

  set value(v: int) {
    console.log(v)
  }

  self(): this {
    return this
  }
}

class ClassDefCompleteImplicitMethodOverload {
  choose(value: int): string {
    return 'int'
  }

  choose(value: string): string {
    return value
  }
}

class ClassDefCompleteExplicitMethodOverload {
  overload choose { chooseInt, chooseString }

  chooseInt(value: int): string {
    return 'int'
  }

  chooseString(value: string): string {
    return value
  }
}

class ClassDefCompleteStaticOverload {
  static overload choose { chooseInt, chooseString }

  static chooseInt(value: int): string {
    return 'int'
  }

  static chooseString(value: string): string {
    return value
  }
}

class ClassDefCompleteStaticAccessor {
  private static innerValue: int = 1

  static get value(): int {
    return ClassDefCompleteStaticAccessor.innerValue
  }

  static set value(v: int) {
    ClassDefCompleteStaticAccessor.innerValue = v
  }
}

class ClassDefCompleteStaticBlock {
  static value: int = 1
  static readonly readonlyValue: int
  private static seed: int = 10

  static {
    ClassDefCompleteStaticBlock.value = 2
    ClassDefCompleteStaticBlock.readonlyValue = ClassDefCompleteStaticBlock.buildReadonlyValue()
  }

  private static buildReadonlyValue(): int {
    return ClassDefCompleteStaticBlock.seed + 5
  }
}

class ClassDefCompleteStaticBlockBase {
  static baseValue: int = 0

  static {
    ClassDefCompleteStaticBlockBase.baseValue = 100
  }
}

class ClassDefCompleteStaticBlockChild extends ClassDefCompleteStaticBlockBase {
  static childValue: int = 0

  static {
    ClassDefCompleteStaticBlockChild.childValue = 200
  }
}

// Unsupported class multiple inheritance example. Keep it as a comment because
// ArkTS classExtendsClause accepts one class type only.
// class ClassDefCompleteInvalidMultipleExtends extends ClassDefCompleteBase, ClassDefCompletePoint {}

// Unsupported nested class example. Current class member grammar accepts
// constructors, methods, accessors, fields, and static blocks, not class
// declarations directly inside a class body.
// class ClassDefCompleteOuter {
//   class ClassDefCompleteInner {}
// }

// Constructor declarations syntactically allow an optional constructor name.
// Keep named constructors outside this positive smoke file until the exact
// construction call form is verified for the current toolchain.
// class ClassDefCompleteNamedConstructor {
//   value: int
//   constructor create(value: int) {
//     this.value = value
//   }
// }

// Native methods/constructors are experimental and require external native
// binding support, so they are not included in this direct runnable example.
// class ClassDefCompleteNativeMember {
//   native nativeMethod(): void
// }

export function arktsClassDefinitionCompleteSmoke(): boolean {
  let point: ClassDefCompletePoint = new ClassDefCompletePoint(1, 2)
  point.move(1, 1)

  let derived: ClassDefCompleteSingleDerived = new ClassDefCompleteSingleDerived()
  let many: ClassDefCompleteImplementsMany = new ClassDefCompleteImplementsMany()
  let both: ClassDefCompleteExtendsAndImplements = new ClassDefCompleteExtendsAndImplements()
  let abs: ClassDefCompleteAbstractBase = new ClassDefCompleteConcreteFromAbstract()
  let fields: ClassDefCompleteFieldTypes = new ClassDefCompleteFieldTypes()
  let stringBox: ClassDefCompleteStringBox = new ClassDefCompleteStringBox('value')
  let genericDerived: ClassDefCompleteGenericDerived<int> = new ClassDefCompleteGenericDerived<int>(5)
  let accessors: ClassDefCompletePropertyByAccessor = new ClassDefCompletePropertyByAccessor()
  let abstractFieldChild: ClassDefCompleteConcreteFromAbstractField = new ClassDefCompleteConcreteFromAbstractField()
  let methodOverride: ClassDefCompleteMethodOverride = new ClassDefCompleteMethodOverride()
  let defaultConstructor: ClassDefCompleteConstructorForms = new ClassDefCompleteConstructorForms()
  let explicitConstructor: ClassDefCompleteConstructorForms = new ClassDefCompleteConstructorForms(1, 'one')
  let methodForms: ClassDefCompleteMethodForms = new ClassDefCompleteMethodForms()
  let implicitOverload: ClassDefCompleteImplicitMethodOverload = new ClassDefCompleteImplicitMethodOverload()
  let explicitOverload: ClassDefCompleteExplicitMethodOverload = new ClassDefCompleteExplicitMethodOverload()

  accessors.value = 7
  ClassDefCompleteStaticAccessor.value = 8

  return point.x == 2 &&
    derived.readProtected() == 1 &&
    many.id == 100 &&
    both.active &&
    abs.compute(5) == 15 &&
    fields.functionField('ok') == 'ok' &&
    stringBox.getItem() == 'value' &&
    genericDerived.getItem() == 5 &&
    accessors.value == 7 &&
    abstractFieldChild.abstractField == 20 &&
    methodOverride.method(1) == 2 &&
    defaultConstructor.first == 0 &&
    explicitConstructor.second == 'one' &&
    methodForms.self() == methodForms &&
    implicitOverload.choose(1) == 'int' &&
    implicitOverload.choose('text') == 'text' &&
    explicitOverload.choose(1) == 'int' &&
    explicitOverload.choose('text') == 'text' &&
    ClassDefCompleteStaticOverload.choose(1) == 'int' &&
    ClassDefCompleteStaticOverload.choose('text') == 'text' &&
    ClassDefCompleteStaticAccessor.value == 8 &&
    ClassDefCompleteStaticBlock.value == 2 &&
    ClassDefCompleteStaticBlock.readonlyValue == 15 &&
    ClassDefCompleteStaticBlockBase.baseValue == 100 &&
    ClassDefCompleteStaticBlockChild.childValue == 200
}

function main(): void {
  arktest.assertEQ(arktsClassDefinitionCompleteSmoke(), true)
}
