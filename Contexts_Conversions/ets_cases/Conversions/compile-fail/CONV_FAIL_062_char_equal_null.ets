// @expect-error: Operator '<' cannot be applied to types 'char' and 'null'.
let c: char = c'a'
let result: boolean = c < null
