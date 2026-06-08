// @expect-error: Type of enumeration constants must be any integer or string type or explicitly defined and they must be of the same type.
enum DoubleIntegerValuesImplicitEnum {
  A = 1.0,
  B = 2.0,
  C = 3.0
}
