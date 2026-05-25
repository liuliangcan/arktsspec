class LambdaSubPass014Base {
  value(): int {
    return 14
  }
}

class LambdaSubPass014Derived extends LambdaSubPass014Base {}

type LambdaSubPass014Producer<T extends LambdaSubPass014Base> = () => T
type LambdaSubPass014Consumer<T extends LambdaSubPass014Base> = (p: T) => int

function main(): void {
  let derivedProducer: LambdaSubPass014Producer<LambdaSubPass014Derived> =
    (): LambdaSubPass014Derived => new LambdaSubPass014Derived()
  let baseProducer: LambdaSubPass014Producer<LambdaSubPass014Base> = derivedProducer

  let baseConsumer: LambdaSubPass014Consumer<LambdaSubPass014Base> =
    (p: LambdaSubPass014Base): int => p.value()
  let derivedConsumer: LambdaSubPass014Consumer<LambdaSubPass014Derived> = baseConsumer

  arktest.assertEQ(baseProducer().value(), 14)
  arktest.assertEQ(derivedConsumer(new LambdaSubPass014Derived()), 14)
}
