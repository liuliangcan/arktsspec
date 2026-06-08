// @expect-error: Operator '<' cannot be applied to types 'char' and 'string'.
let c: char = c'a'
let result: boolean = c < "a"
