class FieldInheritFail016Class {
  field: int = 16

  // @expect-error: ESE0351 field name has already been declared.
  field(): int {
    return 16
  }
}
