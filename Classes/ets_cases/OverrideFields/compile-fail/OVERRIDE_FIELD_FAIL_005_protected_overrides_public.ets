class OverrideFieldFail005Base {
  field: int = 5
}

class OverrideFieldFail005Derived extends OverrideFieldFail005Base {
  // @expect-error: ESE1600001 Access modifier of field 'field' in class 'OverrideFieldFail005Derived' and in the base class 'OverrideFieldFail005Base' must be the same.
  protected override field: int = 50
}
