// @expect-error: Type of enumeration constants must be any integer or string type or explicitly defined and they must be of the same type.
enum InvalidLongInitializerEnum: long {
  A = 1,
  B = "x"
}
