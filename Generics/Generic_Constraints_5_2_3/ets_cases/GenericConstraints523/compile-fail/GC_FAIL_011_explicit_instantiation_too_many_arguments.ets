// @expect-error: Type 'Triple<T,S>' has 2 number of type parameters, but 3 type arguments were provided.
class Base {}
class Triple<T, S extends T> {}

let x: Triple<Base, Base> = new Triple<Base, Base, Base>()
