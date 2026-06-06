let order_133: string[] = []

function track_133(label: string): number {
  order_133.push(label)
  return order_133.length
}

function combine_133(a: number, b: number, c: number): number {
  return a * 100 + b * 10 + c
}

function main(): void {
  let result = combine_133(track_133("a"), track_133("b"), track_133("c"))
  arktest.assertTrue(result == 123)
  arktest.assertTrue(order_133[0] == "a")
  arktest.assertTrue(order_133[1] == "b")
  arktest.assertTrue(order_133[2] == "c")
}
