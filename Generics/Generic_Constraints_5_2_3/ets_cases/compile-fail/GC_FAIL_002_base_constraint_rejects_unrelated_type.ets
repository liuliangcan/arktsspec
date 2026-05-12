// @expect-error: Type argument 'SomeType' should be a subtype of 'Base' constraint
class Base {}
class SomeType {}

class G<T extends Base> {}

let x: G<SomeType> = new G<SomeType>()
