// Expected: compile fail
function f<T>(x: T): void {
  x.toString()
}
