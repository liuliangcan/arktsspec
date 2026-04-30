// Expected runtime:
// 1
// 4
enum NumericContext {
  A,
  B = 2
}

let x: int = NumericContext.A + 1
let y: int = NumericContext.B * 2
console.info(`${x}`)
console.info(`${y}`)
