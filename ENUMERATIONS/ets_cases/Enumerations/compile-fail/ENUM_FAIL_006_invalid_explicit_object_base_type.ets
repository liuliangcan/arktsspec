// @expect-error: Unsupported enum type annotation. Supported enum types are: integral types, floating point types and string.
enum InvalidObjectBaseEnum: Object {
  A = new Object()
}
