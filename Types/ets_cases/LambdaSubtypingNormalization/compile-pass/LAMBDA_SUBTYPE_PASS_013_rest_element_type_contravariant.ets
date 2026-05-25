class LambdaSubPass013Base {
  value(): int {
    return 13
  }
}

class LambdaSubPass013Derived extends LambdaSubPass013Base {}

function main(): void {
  let source: (p: LambdaSubPass013Base, ...rest: LambdaSubPass013Derived[]) => LambdaSubPass013Derived =
    (p: LambdaSubPass013Base, ...rest: LambdaSubPass013Derived[]): LambdaSubPass013Derived => new LambdaSubPass013Derived()
  let target: (p: LambdaSubPass013Derived, ...rest: LambdaSubPass013Derived[]) => LambdaSubPass013Base = source

  arktest.assertEQ(target(new LambdaSubPass013Derived(), new LambdaSubPass013Derived()).value(), 13)
}
