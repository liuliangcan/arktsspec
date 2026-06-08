// @expect-error Syntax error ESY177354: Using object literals to declare types in place is not supported. Please declare types and interfaces explicitly!
type TypeFactorFail002Named = { name: string }

let typeFactorFail002Named: TypeFactorFail002Named = {
  name: "Alice"
}

console.log(typeFactorFail002Named.name)
