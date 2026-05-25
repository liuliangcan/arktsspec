class OverrideFieldFail006Base {
  field: int = 6
}

class OverrideFieldFail006Derived extends OverrideFieldFail006Base {
  // @expect-error: ESE225047 Static field field cannot override base field.
  static override field: int = 60
}
