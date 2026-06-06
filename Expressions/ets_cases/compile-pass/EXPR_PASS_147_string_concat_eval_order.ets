let order_147: string[] = []

function part_147(label: string): string {
  order_147.push(label)
  return label
}

function main(): void {
  let result = part_147("a") + part_147("b") + part_147("c")
  arktest.assertTrue(result == "abc")
  arktest.assertTrue(order_147[0] == "a")
  arktest.assertTrue(order_147[1] == "b")
  arktest.assertTrue(order_147[2] == "c")
}
