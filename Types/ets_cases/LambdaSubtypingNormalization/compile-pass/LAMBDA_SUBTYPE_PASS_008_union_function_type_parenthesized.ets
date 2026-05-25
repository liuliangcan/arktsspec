type LambdaSubPass008Union = ((p: int) => int) | string

function main(): void {
  let v: LambdaSubPass008Union = (p: int): int => p + 8
  let f: (p: int) => int = v as (p: int) => int
  arktest.assertEQ(f(1), 9)
}
