// @expect-error: Cannot use Symbol with string concatenation.
let s: string = "" + Symbol("s")
