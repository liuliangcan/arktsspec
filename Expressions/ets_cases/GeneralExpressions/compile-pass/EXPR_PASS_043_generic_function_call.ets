function identity<T>(v: T): T {
  return v
}
function main(): void {
  let num = identity<number>(42)
  arktest.assertTrue(num == 42)
  let str = identity<string>("hello")
  arktest.assertTrue(str == "hello")
}
