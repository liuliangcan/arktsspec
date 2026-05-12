// @expect-error: Value is possibly nullish.
function touch<T>(x: T): void {
  x.toString()
}
