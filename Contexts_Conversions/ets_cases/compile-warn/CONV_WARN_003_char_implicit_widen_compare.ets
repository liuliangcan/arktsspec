// Expected: compile pass; char widening in relational/equality contexts is
// explicitly allowed by the spec. No warning is mandated.
let c: char = c'a'
let i: int = 100
let result: boolean = c < i
console.info(`${result}`)
