class FieldInheritFail004Base {
  protected field: int = 4
}

class FieldInheritFail004Derived extends FieldInheritFail004Base {
  // @expect-error: ESE1600001 Access modifier of field 'field' in class 'FieldInheritFail004Derived' and in the base class 'FieldInheritFail004Base' must be the same.
  override field: int = 4
}
