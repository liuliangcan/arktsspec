class OverrideFieldFail004Base {
  protected field: int = 4
}

class OverrideFieldFail004Derived extends OverrideFieldFail004Base {
  // @expect-error: ESE1600001 Access modifier of field 'field' in class 'OverrideFieldFail004Derived' and in the base class 'OverrideFieldFail004Base' must be the same.
  override field: int = 40
}
