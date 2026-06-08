let order_135: string[] = []

function arg_135(label: string, value: number): number {
  order_135.push(label)
  return value
}

class Pair_135 {
  sum: number
  constructor(a: number, b: number) {
    order_135.push("ctor")
    this.sum = a + b
  }
}

function main(): void {
  let pair = new Pair_135(arg_135("a", 2), arg_135("b", 3))
  arktest.assertTrue(pair.sum == 5)
  arktest.assertTrue(order_135[0] == "a")
  arktest.assertTrue(order_135[1] == "b")
  arktest.assertTrue(order_135[2] == "ctor")
}
