class OverrideFieldFail007Base {
  static field: int = 7
}

class OverrideFieldFail007Derived extends OverrideFieldFail007Base {
  // @expect-error: ESE49702 The 'override' modifier is invalid here because the base class 'OverrideFieldFail007Base' does not declare this member.
  override field: int = 70
}
