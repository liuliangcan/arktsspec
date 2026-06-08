class FieldInheritFail030Base {
  field: [int] = [30]
}

class FieldInheritFail030Derived extends FieldInheritFail030Base {
  // @expect-error: ESE52491 tuple with different length is not the same field type.
  override field: [int, int] = [30, 31]
}
