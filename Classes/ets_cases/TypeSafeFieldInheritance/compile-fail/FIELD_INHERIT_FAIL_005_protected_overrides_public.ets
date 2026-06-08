class FieldInheritFail005Base {
  field: int = 5
}

class FieldInheritFail005Derived extends FieldInheritFail005Base {
  // @expect-error: ESE1600001 access modifier must be the same as the base field.
  protected override field: int = 5
}
