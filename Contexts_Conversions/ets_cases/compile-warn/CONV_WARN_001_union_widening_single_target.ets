// Expected: compile pass; no warning is mandated by the spec.
// A numeric value can widen to a union only when exactly one larger numeric
// target exists. The ambiguous int -> long | double case is covered by
// compile-fail/CONV_FAIL_093_union_multiple_larger_types.ets.
let s: short = 100
let u: byte | int = s
console.info(`${u}`)
