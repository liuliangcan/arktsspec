// @expect-error: Type 'number' is not assignable to type 'string'.
function foo(s: string): void {}
foo(123)
