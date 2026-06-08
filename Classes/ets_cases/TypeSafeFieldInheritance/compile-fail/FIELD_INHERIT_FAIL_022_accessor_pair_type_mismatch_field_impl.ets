interface FieldInheritFail022Interface {
  get field(): int
  set field(value: string)
}

class FieldInheritFail022Class implements FieldInheritFail022Interface {
  // @expect-error: ESE0319 field cannot implement getter and setter with different types.
  field: int = 22
}
