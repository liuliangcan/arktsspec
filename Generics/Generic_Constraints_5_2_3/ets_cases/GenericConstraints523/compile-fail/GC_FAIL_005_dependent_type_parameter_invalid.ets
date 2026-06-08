// @expect-error: Type argument 'SomeType' should be a subtype of 'Base' constraint
class Base {}
class Derived extends Base {}
class SomeType {}

class G<T, S extends T> {}

let x: G<Base, SomeType> = new G<Base, SomeType>()
