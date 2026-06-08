// Expected runtime:
// a
enum StringEnum { A = "a", B = "b" }
let u: string | number = StringEnum.A
console.info(`${u}`)
