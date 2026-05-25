class LambdaSubPass002Base {
  value(): int {
    return 2
  }
}

class LambdaSubPass002Derived extends LambdaSubPass002Base {
  extra(): int {
    return 20
  }
}

function main(): void {
  let f: (p: LambdaSubPass002Base) => LambdaSubPass002Base =
    (p: LambdaSubPass002Base): LambdaSubPass002Derived => new LambdaSubPass002Derived()

  arktest.assertEQ(f(new LambdaSubPass002Base()).value(), 2)
}
