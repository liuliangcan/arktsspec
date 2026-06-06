class Container_39 {
  getValue<T>(v: T): T {
    return v
  }
}
function main(): void {
  let c = new Container_39()
  let num = c.getValue<number>(42)
  arktest.assertTrue(num == 42)
}
