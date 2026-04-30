// @expect-error: ESE0010 Value is possibly nullish.
let a: Any = null
let x = a?.toString()
