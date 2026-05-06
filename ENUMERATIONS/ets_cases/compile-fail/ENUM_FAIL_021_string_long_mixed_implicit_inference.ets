// @expect-error: Type of enumeration constants must be any integer or string type or explicitly defined and they must be of the same type.
enum StringLongMixedImplicitEnum {
  A = "hello",
  B = 2147483648
}
