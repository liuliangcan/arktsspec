class FieldInheritFail008Base {
  field: int = 8
}

class FieldInheritFail008Derived extends FieldInheritFail008Base {
  // @expect-error: ESE45073 property cannot be overridden as an accessor.
  override get field(): int {
    return 8
  }
}
