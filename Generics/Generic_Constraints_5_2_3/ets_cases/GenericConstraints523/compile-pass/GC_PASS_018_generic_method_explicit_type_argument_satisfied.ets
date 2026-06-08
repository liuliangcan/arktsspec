// Known issue: spec-based design expects explicit method type argument to satisfy the method-level constraint, but current toolchain rejects this case
class Base {}
class Derived extends Base {}

class Holder<T extends Base> {
  keep<U extends T>(x: U): U {
    return x
  }
}

function main(): void {
  let h: Holder<Derived> = new Holder<Derived>()
  let x: Derived = h.keep<Derived>(new Derived())
  arktest.assertTrue(x instanceof Derived)
}
