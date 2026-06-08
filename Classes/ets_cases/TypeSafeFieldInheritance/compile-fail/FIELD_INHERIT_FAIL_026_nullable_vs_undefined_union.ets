class FieldInheritFail026Base {
  field: int | null = null
}

class FieldInheritFail026Derived extends FieldInheritFail026Base {
  // @expect-error: ESE52491 int | undefined is not the same field type as int | null.
  override field: int | undefined = 26
}
