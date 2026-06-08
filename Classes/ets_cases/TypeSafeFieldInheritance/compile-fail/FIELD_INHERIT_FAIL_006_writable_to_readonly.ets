class FieldInheritFail006Base {
  field: int = 6
}

class FieldInheritFail006Derived extends FieldInheritFail006Base {
  // @expect-error: ESE1484256 writable base field cannot be overridden by readonly field.
  override readonly field: int = 6
}
