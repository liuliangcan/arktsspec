// @expect-error: No matching call signature for keep(Other)
class Base {}
class Derived extends Base {}
class Other {}

class Holder<T extends Base> {
  keep<U extends T>(x: U): U {
    return x
  }
}

let h: Holder<Base> = new Holder<Base>()
let x: Other = h.keep<Other>(new Other())
