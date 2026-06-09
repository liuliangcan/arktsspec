class FieldInheritFail007Base {
  field: int = 7
}

class FieldInheritFail007Derived extends FieldInheritFail007Base {
  // @expect-error: ESE1049305 An overridden field 'field' must be initialized explicitly, either by using an initializer or in a constructor.
  override field: int
}
