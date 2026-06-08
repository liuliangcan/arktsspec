class Base {}
class SomeType {}

class H<T extends Base | SomeType> {}

function main(): void {
  let x: H<SomeType> = new H<SomeType>()
  arktest.assertTrue(x != null)
}
