// @expect-error: Type 'StringEnum' is not assignable to type 'number'.
enum StringEnum { A = "a", B = "b" }
let n: number = StringEnum.A
