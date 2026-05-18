// Expected runtime:
// undefined
type R = ReturnType<Function>

let x: R = undefined
console.info(`${x}`)
