let order1: string[] = []
function track1(s: string): number {
  order1.push(s)
  return 1
}
function main(): void {
  let result1 = track1("cond") ? track1("true") : track1("false")
  arktest.assertTrue(order1.length == 2)
  arktest.assertTrue(order1[0] == "cond")
  arktest.assertTrue(order1[1] == "true")
}
