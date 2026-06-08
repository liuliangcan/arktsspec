// @expect-error: Type of enumeration constants must be any integer or string type or explicitly defined and they must be of the same type.
enum MultiTypeMixedEnum {
  A = 1,
  B = "two",
  C = true
}
