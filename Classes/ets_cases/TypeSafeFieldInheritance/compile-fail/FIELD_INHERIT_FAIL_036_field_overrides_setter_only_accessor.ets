class FieldInheritFail036Base {
  set field(value: int) {}
}

class FieldInheritFail036Derived extends FieldInheritFail036Base {
  // @expect-error: ESE129829 field cannot override setter-only accessor.
  override field: int = 36
}
