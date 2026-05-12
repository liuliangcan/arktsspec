// @expect-error: Value is possibly nullish.
function f<T>(x: T): void {
  let y = x.foo
}
