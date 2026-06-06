let order_136: string[] = []

function array_136(): number[] {
  order_136.push("array")
  return [10, 20, 30]
}

function index_136(): int {
  order_136.push("index")
  return 1
}

function main(): void {
  let value = array_136()[index_136()]
  arktest.assertTrue(value == 20)
  arktest.assertTrue(order_136[0] == "array")
  arktest.assertTrue(order_136[1] == "index")
}
