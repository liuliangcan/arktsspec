// @expect-error: Type 'StringEnum' is not assignable to type 'number | boolean'.
enum StringEnum { A = "a", B = "b" }
let u: number | boolean = StringEnum.A
