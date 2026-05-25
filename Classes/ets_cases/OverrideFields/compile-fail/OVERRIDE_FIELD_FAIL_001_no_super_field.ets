class OverrideFieldFail001Base {
  field: int = 1
}

class OverrideFieldFail001Derived extends OverrideFieldFail001Base {
  // @expect-error: ESE49702 The 'override' modifier is invalid here because the base class 'OverrideFieldFail001Base' does not declare this member.
  override other: int = 2
}
