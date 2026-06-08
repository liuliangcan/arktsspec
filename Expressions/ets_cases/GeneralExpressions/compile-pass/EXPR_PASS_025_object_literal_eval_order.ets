let order_25: string[] = []
function track_25(s: string): number {
  order_25.push(s)
  return 1
}
class Test_25 {
  a: number = 0
  b: number = 0
}
function main(): void {
  let t: Test_25 = { a: track_25("first"), b: track_25("second") }
  arktest.assertTrue(order_25.length == 2)
  arktest.assertTrue(order_25[0] == "first")
  arktest.assertTrue(order_25[1] == "second")
}
