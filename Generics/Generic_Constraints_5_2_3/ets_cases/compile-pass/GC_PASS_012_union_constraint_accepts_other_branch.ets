class Base {}
class SomeType {}

function keep<T extends Base | SomeType>(x: T): T {
  return x
}

function main(): void {
  let x: SomeType = keep<SomeType>(new SomeType())
  arktest.assertTrue(x instanceof SomeType)
}
