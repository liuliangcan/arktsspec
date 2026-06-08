let order_148: string[] = []

function value_148(label: string, value: string | null): string | null {
  order_148.push(label)
  return value
}

function main(): void {
  let result = value_148("a", null) ?? value_148("b", null) ?? value_148("c", "ok")
  arktest.assertTrue(result == "ok")
  arktest.assertTrue(order_148.length == 3)
  arktest.assertTrue(order_148[0] == "a")
  arktest.assertTrue(order_148[1] == "b")
  arktest.assertTrue(order_148[2] == "c")
}
