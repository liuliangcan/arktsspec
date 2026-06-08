class Counter_31 {
  static count: number = 0
}
function main(): void {
  Counter_31.count = 10
  let c = Counter_31.count
  arktest.assertTrue(c == 10)
}
