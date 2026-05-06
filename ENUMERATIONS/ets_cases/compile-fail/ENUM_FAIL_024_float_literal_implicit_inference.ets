// @expect-error: Type of enumeration constants must be any integer or string type or explicitly defined and they must be of the same type.
enum FloatLiteralImplicitEnum {
  A = 1.5f,
  B = 2.0f
}
