class OverrideFieldFail010Base {
  field: int = 10
}

class OverrideFieldFail010Derived extends OverrideFieldFail010Base {
  private shadow: int = 100

  // @expect-error: ESE45073 'field' is defined as a property in class 'OverrideFieldFail010Base', but is overridden here in 'OverrideFieldFail010Derived' as an accessor.
  set field(v: int) {
    this.shadow = v
  }
}
