// Expected: compile pass; precision loss is permitted by numeric casting.
// The spec does not mandate a warning for this conversion.
let d: double = 3.141592653589793
let result: int = d.toInt()
console.info(`${result}`)
