interface FieldInheritFail021Interface {
  set field(value: int)
}

class FieldInheritFail021Class implements FieldInheritFail021Interface {
  field: int = 21
}

let fail021Value: FieldInheritFail021Interface = new FieldInheritFail021Class()
  // @expect-error: ESE0211 Cannot read from this property because it is writeonly.
let fail021Read: int = fail021Value.field
