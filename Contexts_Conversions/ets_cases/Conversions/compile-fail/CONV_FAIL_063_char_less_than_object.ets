// @expect-error: Operator '<' cannot be applied to types 'char' and 'Object'.
let c: char = c'a'
let result: boolean = c < {}
