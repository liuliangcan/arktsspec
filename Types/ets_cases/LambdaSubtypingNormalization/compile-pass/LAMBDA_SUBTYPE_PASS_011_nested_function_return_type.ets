class LambdaSubPass011Base {
  value(): int {
    return 11
  }
}

class LambdaSubPass011Derived extends LambdaSubPass011Base {}

type LambdaSubPass011InnerSource = (p: LambdaSubPass011Base) => LambdaSubPass011Derived
type LambdaSubPass011InnerTarget = (p: LambdaSubPass011Derived) => LambdaSubPass011Base

function main(): void {
  let source: () => LambdaSubPass011InnerSource = (): LambdaSubPass011InnerSource => {
    return (p: LambdaSubPass011Base): LambdaSubPass011Derived => new LambdaSubPass011Derived()
  }
  let target: () => LambdaSubPass011InnerTarget = source
  let fn: LambdaSubPass011InnerTarget = target()

  arktest.assertEQ(fn(new LambdaSubPass011Derived()).value(), 11)
}
