class LambdaSubPass010Base {
  value(): int {
    return 10
  }
}

class LambdaSubPass010Derived extends LambdaSubPass010Base {}

function main(): void {
  let source: (p: LambdaSubPass010Base) => LambdaSubPass010Derived =
    (p: LambdaSubPass010Base): LambdaSubPass010Derived => new LambdaSubPass010Derived()
  let target: (p: LambdaSubPass010Derived) => LambdaSubPass010Base = source

  arktest.assertEQ(target(new LambdaSubPass010Derived()).value(), 10)
}
