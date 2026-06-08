interface FieldInheritFail011I1 {
  field: int
}

interface FieldInheritFail011I2 {
  field: string
}

class FieldInheritFail011Class implements FieldInheritFail011I1, FieldInheritFail011I2 {
  // @expect-error: ESE985118 one field cannot implement same-name interface properties with incompatible types.
  field: int = 11
}
