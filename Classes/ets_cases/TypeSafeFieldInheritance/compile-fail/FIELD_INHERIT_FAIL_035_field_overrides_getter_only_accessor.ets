class FieldInheritFail035Base {
  get field(): int {
    return 35
  }
}

class FieldInheritFail035Derived extends FieldInheritFail035Base {
  // @expect-error: ESE129829 'field' is defined as an accessor in class 'FieldInheritFail035Base', but is overridden here in 'FieldInheritFail035Derived' as an instance property.
  override field: int = 35
}
