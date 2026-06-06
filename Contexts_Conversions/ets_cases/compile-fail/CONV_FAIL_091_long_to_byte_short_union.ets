// @expect-error: Type 'long' is not assignable to type 'byte | short'.
let l: long = 100
let u: byte | short = l
