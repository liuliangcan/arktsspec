// @expect-error: expected NonNullable<Any> to reject null (known issue: current toolchain compiles successfully)
// Pending confirmation with compiler/language developers.
let x: NonNullable<Any> = null
