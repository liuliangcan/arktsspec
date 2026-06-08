class Base {}
class Derived extends Base {}

function take<T extends Base>(x: T): T {
  return x
}

function main(): void {
  let x: Derived = take(new Derived())
  arktest.assertTrue(x instanceof Derived)
}
