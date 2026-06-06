// @expect-error: String enum cannot be converted to numeric type.
enum StringEnum { A = "a", B = "b" }
let result: int = StringEnum.A
