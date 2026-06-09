class FieldInheritFail009Base {
  get field(): int {
    return 9
  }

  set field(value: int) {}
}

class FieldInheritFail009Derived extends FieldInheritFail009Base {
  // @expect-error: ESE129829 'field' is defined as an accessor in class 'FieldInheritFail009Base', but is overridden here in 'FieldInheritFail009Derived' as an instance property.
  override field: int = 9
}
