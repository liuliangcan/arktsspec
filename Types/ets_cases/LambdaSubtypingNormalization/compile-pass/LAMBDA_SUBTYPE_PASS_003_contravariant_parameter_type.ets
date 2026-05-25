class LambdaSubPass003Base {
  value(): int {
    return 3
  }
}

class LambdaSubPass003Derived extends LambdaSubPass003Base {}

function main(): void {
  let f: (p: LambdaSubPass003Derived) => LambdaSubPass003Base =
    (p: LambdaSubPass003Base): LambdaSubPass003Base => p

  arktest.assertEQ(f(new LambdaSubPass003Derived()).value(), 3)
}
