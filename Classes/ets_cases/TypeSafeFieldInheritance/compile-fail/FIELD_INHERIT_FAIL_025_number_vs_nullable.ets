class FieldInheritFail025Base {
  field: int = 25
}

class FieldInheritFail025Derived extends FieldInheritFail025Base {
  // @expect-error: ESE52491 int | null is not the same field type as int.
  override field: int | null = 25
}
