// Expected: compile fail
const enum ConstEnumWithLongValues {
  A = 2147483648,
  B = 0
}
