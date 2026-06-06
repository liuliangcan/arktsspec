// @expect-error: Type 'StringEnum' is not assignable to type 'char'.
enum StringEnum { A = "a", B = "b" }
let c: char = StringEnum.A
