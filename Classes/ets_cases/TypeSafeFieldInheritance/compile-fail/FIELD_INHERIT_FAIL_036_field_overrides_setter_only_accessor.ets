class FieldInheritFail036Base {
  set field(value: int) {}
}

class FieldInheritFail036Derived extends FieldInheritFail036Base {
  // @expect-error: ESE129829 'field' is defined as an accessor in class 'FieldInheritFail036Base', but is overridden here in 'FieldInheritFail036Derived' as an instance property.
  override field: int = 36
}
