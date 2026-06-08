class Base {}
class Derived extends Base {}
class MoreDerived extends Derived {}

class Triple<T, S extends T, R extends S> {
  first: T
  second: S
  third: R

  constructor(first: T, second: S, third: R) {
    this.first = first
    this.second = second
    this.third = third
  }
}

function main(): void {
  let x: Triple<Base, Derived, MoreDerived> =
    new Triple<Base, Derived, MoreDerived>(new Base(), new Derived(), new MoreDerived())
  arktest.assertTrue(x.third instanceof MoreDerived)
}
