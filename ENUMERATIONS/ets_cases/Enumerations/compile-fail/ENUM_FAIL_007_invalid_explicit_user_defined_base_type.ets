// @expect-error: Unsupported enum type annotation. Supported enum types are: integral types, floating point types and string.
class UserDefinedBaseType {
}

enum InvalidUserDefinedBaseEnum: UserDefinedBaseType {
  A
}
