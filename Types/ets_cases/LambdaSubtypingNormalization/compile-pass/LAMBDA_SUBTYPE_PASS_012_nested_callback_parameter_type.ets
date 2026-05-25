class LambdaSubPass012Base {
  value(): int {
    return 12
  }
}

class LambdaSubPass012Derived extends LambdaSubPass012Base {}

type LambdaSubPass012NarrowCallback = (p: LambdaSubPass012Base) => LambdaSubPass012Derived
type LambdaSubPass012WideCallback = (p: LambdaSubPass012Derived) => LambdaSubPass012Base

function main(): void {
  let source: (cb: LambdaSubPass012WideCallback) => int =
    (cb: LambdaSubPass012WideCallback): int => cb(new LambdaSubPass012Derived()).value()
  let target: (cb: LambdaSubPass012NarrowCallback) => int = source

  let result: int = target((p: LambdaSubPass012Base): LambdaSubPass012Derived => new LambdaSubPass012Derived())
  arktest.assertEQ(result, 12)
}
