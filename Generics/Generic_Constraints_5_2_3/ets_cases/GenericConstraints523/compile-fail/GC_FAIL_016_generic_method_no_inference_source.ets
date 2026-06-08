// @expect-error: No matching call signature for bar()
class Base {}

class Holder<T extends Base> {
  bar<U extends T>(): void {}
}

let h: Holder<Base> = new Holder<Base>()
h.bar()
