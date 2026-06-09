class FieldInheritFail005Base {
  field: int = 5
}

class FieldInheritFail005Derived extends FieldInheritFail005Base {
  // @expect-error: ESE1600001 Access modifier of field 'field' in class 'FieldInheritFail005Derived' and in the base class 'FieldInheritFail005Base' must be the same.
  protected override field: int = 5
}
