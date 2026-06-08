class Base {}
class Derived extends Base {}

function keep<T extends Base>(x: T): T {
  return x
}

function main(): void {
  let x: Derived = keep<Derived>(new Derived())
  arktest.assertTrue(x instanceof Derived)
}
