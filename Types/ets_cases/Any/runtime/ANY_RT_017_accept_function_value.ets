// Expected runtime:
// 1
let x: Any = (): int => { return 1 }
console.info(`${(x as () => int)()}`)
