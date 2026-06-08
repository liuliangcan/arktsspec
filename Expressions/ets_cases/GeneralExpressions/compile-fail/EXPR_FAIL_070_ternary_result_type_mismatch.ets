// @expect-error: ternary result union is not assignable to number
let flag: boolean = true
let n: number = flag ? 1 : "text"
