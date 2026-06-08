// @expect-error: Variable 'A' has already been declared.
enum DuplicateNameEnum {
  A = 1,
  A = 2
}
