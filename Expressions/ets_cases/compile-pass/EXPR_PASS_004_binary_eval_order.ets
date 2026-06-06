let order: string[] = []
function track(s: string): number {
  order.push(s)
  return 1
}
function main(): void {
  let result = track("left") + track("right")
  arktest.assertTrue(order.length == 2)
  arktest.assertTrue(order[0] == "left")
  arktest.assertTrue(order[1] == "right")
}
