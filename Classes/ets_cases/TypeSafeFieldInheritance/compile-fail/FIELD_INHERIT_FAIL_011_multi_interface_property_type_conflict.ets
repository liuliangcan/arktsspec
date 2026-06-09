interface FieldInheritFail011I1 {
  field: int
}

interface FieldInheritFail011I2 {
  field: string
}

class FieldInheritFail011Class implements FieldInheritFail011I1, FieldInheritFail011I2 {
  // @expect-error: ESE985118 Class member field with type Int in FieldInheritFail011Class cannot implement field with type String property from interface FieldInheritFail011I2 because the implementing return type is not compatible with the interface return type.
  field: int = 11
}
