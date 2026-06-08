// @expect-error: Type 'Pair<T,S>' has 2 number of type parameters, but 1 type arguments were provided.
class Base {}
class Derived extends Base {}
class Pair<T, S extends T> {}

let x: Pair<Base, Derived> = new Pair<Base>()
