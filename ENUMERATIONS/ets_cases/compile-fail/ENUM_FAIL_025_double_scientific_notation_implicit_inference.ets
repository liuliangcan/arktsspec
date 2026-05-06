// @expect-error: Type of enumeration constants must be any integer or string type or explicitly defined and they must be of the same type.
enum DoubleScientificImplicitEnum {
  A = 1.0e10,
  B = 2.5e-3
}
