// @expect-error: Type 'int' is not assignable to type 'byte | short'.
let i: int = 100
let u: byte | short = i
