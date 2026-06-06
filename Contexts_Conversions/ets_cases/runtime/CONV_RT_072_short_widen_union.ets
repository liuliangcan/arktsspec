// Expected runtime:
// true
let s: short = 1
let u: byte | int = s
console.info(`${u instanceof int}`)
