// @expect-error: Const enum is not yet supported.
const enum ConstEnumWithLongValues {
  A = 2147483648,
  B = 0
}
