// @expect-error: Type 'StringEnum' is not assignable to type 'boolean'.
enum StringEnum { A = "a", B = "b" }
let b: boolean = StringEnum.A
