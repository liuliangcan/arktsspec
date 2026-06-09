class FieldInheritFail003Base {
  field: int = 3
}

class FieldInheritFail003Derived extends FieldInheritFail003Base {
  // @expect-error: ESE225047 Static field field cannot override base field.
  static override field: int = 3
}
