class FieldInheritFail009Base {
  get field(): int {
    return 9
  }

  set field(value: int) {}
}

class FieldInheritFail009Derived extends FieldInheritFail009Base {
  // @expect-error: ESE129829 accessor cannot be overridden as an instance property.
  override field: int = 9
}
