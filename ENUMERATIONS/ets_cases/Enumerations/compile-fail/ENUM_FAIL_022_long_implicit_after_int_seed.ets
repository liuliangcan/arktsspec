// @expect-error: expected enum implicit successor after int seed overflow to be rejected (known issue: current toolchain compiles successfully)
enum LongImplicitAfterIntSeedEnum {
  A = 2147483647,
  B
}
