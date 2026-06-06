// Expected runtime:
// a
enum StringEnum { A = "a", B = "b", C = "c" }
let s: string = "" + StringEnum.A
console.info(s)
