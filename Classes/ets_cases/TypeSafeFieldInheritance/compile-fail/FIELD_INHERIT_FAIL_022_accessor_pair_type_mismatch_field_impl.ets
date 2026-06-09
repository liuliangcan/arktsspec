interface FieldInheritFail022Interface {
  get field(): int
  set field(value: string)
}

class FieldInheritFail022Class implements FieldInheritFail022Interface {
  // @expect-error: ESE0319 Type 'Int' is not compatible with type 'String' at property 'field'
  field: int = 22
}
