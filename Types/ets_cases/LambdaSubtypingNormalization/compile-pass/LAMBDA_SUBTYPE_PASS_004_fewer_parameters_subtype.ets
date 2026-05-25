function acceptLambdaSubPass004(f: (p: int, q: int) => int): int {
  return f(4, 100)
}

function main(): void {
  let result: int = acceptLambdaSubPass004((p: int): int => p + 1)
  arktest.assertEQ(result, 5)
}
