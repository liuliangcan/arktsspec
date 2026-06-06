// @expect-error: cannot spread into non-rest parameters
function foo(a: number, b: number): void {}
let nums = [1, 2]
foo(...nums)
