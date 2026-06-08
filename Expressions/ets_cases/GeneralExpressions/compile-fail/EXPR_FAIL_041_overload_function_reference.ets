// @expect-error: overloaded function cannot be used as reference
function foo(n: number): void {}
function foo(s: string): void {}
let f = foo
