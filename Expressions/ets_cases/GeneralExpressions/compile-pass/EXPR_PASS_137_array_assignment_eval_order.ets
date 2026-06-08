let order_137: string[] = []
let values_137: number[] = [0, 0]

function array_137(): number[] {
  order_137.push("array")
  return values_137
}

function index_137(): int {
  order_137.push("index")
  return 1
}

function rhs_137(): number {
  order_137.push("rhs")
  return 42
}

function main(): void {
  array_137()[index_137()] = rhs_137()
  arktest.assertTrue(values_137[1] == 42)
  arktest.assertTrue(order_137[0] == "array")
  arktest.assertTrue(order_137[1] == "index")
  arktest.assertTrue(order_137[2] == "rhs")
}
