// @expect-error: Type argument 'Other' should be a subtype of 'Derived' constraint
class Base {}
class Derived extends Base {}
class Other extends Base {}

class Triple<T, S extends T, R extends S> {}

let x: Triple<Base, Derived, Other> = new Triple<Base, Derived, Other>()
