interface FieldInheritFail021Interface {
  set field(value: int)
}

class FieldInheritFail021Class implements FieldInheritFail021Interface {
  field: int = 21
}

let fail021Value: FieldInheritFail021Interface = new FieldInheritFail021Class()
// @expect-error: ESE0211 setter-only interface property has no getter.
let fail021Read: int = fail021Value.field
