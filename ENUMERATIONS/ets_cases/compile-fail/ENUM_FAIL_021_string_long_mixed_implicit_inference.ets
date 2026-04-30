// Expected: compile fail
enum StringLongMixedImplicitEnum {
  A = "hello",
  B = 2147483648
}
