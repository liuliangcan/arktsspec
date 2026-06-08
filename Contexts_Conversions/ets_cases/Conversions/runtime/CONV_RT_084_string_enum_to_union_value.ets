// Expected runtime:
// a
enum StringEnum { A = "a", B = "b", C = "c" }
let u: string | number = StringEnum.A
console.info(`${u}`)
