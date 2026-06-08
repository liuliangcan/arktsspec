class Base {}

class Pair<T, S extends T> {
  first: T
  second: S

  constructor(first: T, second: S) {
    this.first = first
    this.second = second
  }
}

function main(): void {
  let x: Pair<Base, Base> = new Pair<Base, Base>(new Base(), new Base())
  arktest.assertTrue(x.first instanceof Base)
}
