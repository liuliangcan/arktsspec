class OverrideFieldFail009Base {
  field: int = 9
}

class OverrideFieldFail009Derived extends OverrideFieldFail009Base {
  private shadow: int = 90

  // @expect-error: ESE45073 'field' is defined as a property in class 'OverrideFieldFail009Base', but is overridden here in 'OverrideFieldFail009Derived' as an accessor.
  get field(): int {
    return this.shadow
  }
}
