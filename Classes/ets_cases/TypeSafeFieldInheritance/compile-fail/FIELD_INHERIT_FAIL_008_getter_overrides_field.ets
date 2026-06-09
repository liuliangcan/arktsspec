class FieldInheritFail008Base {
  field: int = 8
}

class FieldInheritFail008Derived extends FieldInheritFail008Base {
  // @expect-error: ESE45073 'field' is defined as a property in class 'FieldInheritFail008Base', but is overridden here in 'FieldInheritFail008Derived' as an accessor.
  override get field(): int {
    return 8
  }
}
