interface TypeFactorFail001Named {
  name: string
}

interface TypeFactorFail001Aged {
  age: int
}

// @expect-error Syntax error ESY145527: Intersection types are not supported, use inheritance instead!
type TypeFactorFail001Person = TypeFactorFail001Named & TypeFactorFail001Aged

let typeFactorFail001Person: TypeFactorFail001Person = {
  name: "Alice",
  age: 30
}

console.log(typeFactorFail001Person.name)
