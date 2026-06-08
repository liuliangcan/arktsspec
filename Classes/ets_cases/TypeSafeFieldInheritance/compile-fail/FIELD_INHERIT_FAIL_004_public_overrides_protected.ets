class FieldInheritFail004Base {
  protected field: int = 4
}

class FieldInheritFail004Derived extends FieldInheritFail004Base {
  // @expect-error: ESE1600001 access modifier must be the same as the base field.
  override field: int = 4
}
