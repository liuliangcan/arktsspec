// Expected runtime:
// 2
let t: [number, number] = [1, 2]
let x: Tuple = t
let result: int = 0

if ((x instanceof [number]) && x.length == 1) {
  result = 1
} else if ((x instanceof [number, number]) && x.length == 2) {
  result = 2
}

console.info(`${result}`)
