class FieldInheritFail003Base {
  field: int = 3
}

class FieldInheritFail003Derived extends FieldInheritFail003Base {
  // @expect-error: ESE225047 static field cannot override base field; ESY69198 static cannot be used with override.
  static override field: int = 3
}
