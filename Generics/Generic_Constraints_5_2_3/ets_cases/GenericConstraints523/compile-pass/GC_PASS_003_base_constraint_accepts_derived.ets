class Base {}
class Derived extends Base {}

class G<T extends Base> {}

function main(): void {
  let x: G<Derived> = new G<Derived>()
  arktest.assertTrue(x != null)
}
