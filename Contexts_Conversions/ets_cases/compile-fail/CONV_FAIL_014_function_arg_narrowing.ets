// @expect-error: Type 'int' is not assignable to type 'byte'.
function foo(b: byte): void {}
let i: int = 300
foo(i)
