class OverrideFieldFail008Base {
  field: int = 8
}

class OverrideFieldFail008Derived extends OverrideFieldFail008Base {
  // @expect-error: ESE1049305 An overridden field 'field' must be initialized explicitly, either by using an initializer or in a constructor.
  override field: int
}
