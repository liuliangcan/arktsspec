type LambdaSubPass007F1 = (p: int) => int
type LambdaSubPass007F2 = (p: int) => int
type LambdaSubPass007Union = LambdaSubPass007F1 | LambdaSubPass007F2

function apply(f: LambdaSubPass007Union): int {
  return f(7)
}

function main(): void {
  let f: LambdaSubPass007Union = (p: int): int => p + 1
  arktest.assertEQ(apply(f), 8)
}
