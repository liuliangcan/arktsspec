class Base {}
class Derived extends Base {}

class G<T, S extends T> {}

function main(): void {
  let x: G<Base, Derived> = new G<Base, Derived>()
  arktest.assertTrue(x != null)
}
