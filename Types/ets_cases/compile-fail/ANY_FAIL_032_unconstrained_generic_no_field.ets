// Expected: compile fail
function f<T>(x: T): void {
  let y = x.foo
}
