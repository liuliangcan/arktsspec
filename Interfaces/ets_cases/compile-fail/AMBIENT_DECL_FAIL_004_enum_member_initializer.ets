// @expect-error: Expected compile-time error because ambient enum members must not have initializers. Known issue: current toolchain compiles successfully, pending developer feedback.
declare enum BadAmbientEnum {
  Red = 1,
  Green
}
