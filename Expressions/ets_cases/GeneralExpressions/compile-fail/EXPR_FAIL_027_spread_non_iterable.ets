// @expect-error: cannot spread non-iterable object
let obj = { x: 1, y: 2 }
let arr = [...obj]
