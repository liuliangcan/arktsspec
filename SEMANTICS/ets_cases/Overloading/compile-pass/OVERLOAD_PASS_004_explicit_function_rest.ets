function overloadPass004Two(a: int, b: int): int {
  return a + b
}

function overloadPass004Many(...items: int[]): int {
  let result: int = 0
  for (let i: int = 0; i < items.length; i++) {
    result += items[i]
  }
  return result
}

overload overloadPass004Sum { overloadPass004Two, overloadPass004Many }

function main(): void {
  arktest.assertEQ(overloadPass004Sum(1, 2), 3)
  arktest.assertEQ(overloadPass004Sum(1, 2, 3), 6)
}
