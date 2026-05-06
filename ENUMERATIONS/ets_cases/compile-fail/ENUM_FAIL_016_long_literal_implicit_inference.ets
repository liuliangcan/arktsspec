// @expect-error: Type of enumeration constants must be any integer or string type or explicitly defined and they must be of the same type.
enum LongLiteralImplicitEnum {
  A = 2147483648,
  B = 0
}
