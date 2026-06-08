class FieldInheritFail013Base {
  field: int | string = 13
}

class FieldInheritFail013Derived extends FieldInheritFail013Base {
  // @expect-error: ESE52491 union narrowing is not the same field type.
  override field: int = 13
}
