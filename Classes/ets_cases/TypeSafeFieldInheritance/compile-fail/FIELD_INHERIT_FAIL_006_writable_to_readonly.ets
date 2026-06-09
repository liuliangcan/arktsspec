class FieldInheritFail006Base {
  field: int = 6
}

class FieldInheritFail006Derived extends FieldInheritFail006Base {
  // @expect-error: ESE1484256 Class FieldInheritFail006Derived cannot extend class FieldInheritFail006Base because field field has readonly modifier.
  override readonly field: int = 6
}
