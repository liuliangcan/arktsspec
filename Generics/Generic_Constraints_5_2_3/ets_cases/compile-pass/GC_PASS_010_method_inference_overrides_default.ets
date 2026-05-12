class Base {}
class Derived extends Base {}

class Holder<T extends Base> {
  foo<U = T>(x: U): U {
    return x
  }
}

function main(): void {
  let h: Holder<Derived> = new Holder<Derived>()
  let x: string = h.foo('x')
  arktest.assertTrue(x == 'x')
}
