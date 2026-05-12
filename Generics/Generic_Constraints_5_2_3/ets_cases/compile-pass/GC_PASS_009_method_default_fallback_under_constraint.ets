// Known issue: spec-based design expects fallback to enclosing type argument, but current toolchain rejects this case
class Base {}
class Derived extends Base {}

class Holder<T extends Base> {
  value: T

  constructor(value: T) {
    this.value = value
  }

  bar<U = T>(): U {
    return this.value as U
  }
}

function main(): void {
  let h: Holder<Derived> = new Holder<Derived>(new Derived())
  let x: Derived = h.bar()
  arktest.assertTrue(x instanceof Derived)
}
