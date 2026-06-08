class FieldInheritFail035Base {
  get field(): int {
    return 35
  }
}

class FieldInheritFail035Derived extends FieldInheritFail035Base {
  // @expect-error: ESE129829 field cannot override getter-only accessor.
  override field: int = 35
}
