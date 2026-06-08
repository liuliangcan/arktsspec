class FieldInheritFail007Base {
  field: int = 7
}

class FieldInheritFail007Derived extends FieldInheritFail007Base {
  // @expect-error: ESE1049305 overridden field must be initialized explicitly.
  override field: int
}
