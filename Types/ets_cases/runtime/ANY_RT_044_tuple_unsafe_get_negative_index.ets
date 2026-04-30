// Expected runtime:
// throw runtime error
let t: [int, string] = [1, "a"]
console.info(`${t.unsafeGet(-1)}`)
