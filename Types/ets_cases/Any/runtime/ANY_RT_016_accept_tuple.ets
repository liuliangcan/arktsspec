// Expected runtime:
// 1
let t: [int, string] = [1, "a"]
let x: Any = t
console.info(`${(x as [int, string]).unsafeGet(0)}`)
