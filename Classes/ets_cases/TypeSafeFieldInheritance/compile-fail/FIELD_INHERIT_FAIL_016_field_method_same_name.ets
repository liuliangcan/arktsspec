class FieldInheritFail016Class {
  field: int = 16

  // @expect-error: ESE0351 Variable 'field' has already been declared.
  field(): int {
    return 16
  }
}
