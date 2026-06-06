let order_134: string[] = []

class Target_134 {
  call(a: number, b: number): number {
    order_134.push("method")
    return a + b
  }
}

function receiver_134(): Target_134 {
  order_134.push("receiver")
  return new Target_134()
}

function arg_134(label: string, value: number): number {
  order_134.push(label)
  return value
}

function main(): void {
  let result = receiver_134().call(arg_134("arg1", 1), arg_134("arg2", 2))
  arktest.assertTrue(result == 3)
  arktest.assertTrue(order_134[0] == "receiver")
  arktest.assertTrue(order_134[1] == "arg1")
  arktest.assertTrue(order_134[2] == "arg2")
  arktest.assertTrue(order_134[3] == "method")
}
