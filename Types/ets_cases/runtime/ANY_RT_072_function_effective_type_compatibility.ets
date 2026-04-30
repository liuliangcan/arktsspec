// Expected runtime:
// true
let f: Function = (x: int, y: string): boolean => { return x > 0 && y.length > 0 }
console.info(`${f != null}`)
