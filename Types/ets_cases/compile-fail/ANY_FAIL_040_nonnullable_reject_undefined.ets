// @expect-error: expected NonNullable<Any> to reject undefined (known issue: current toolchain compiles successfully)
// Pending confirmation with compiler/language developers.
let x: NonNullable<Any> = undefined
