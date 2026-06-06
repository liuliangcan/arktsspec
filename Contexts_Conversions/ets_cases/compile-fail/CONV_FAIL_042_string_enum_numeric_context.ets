// @expect-error: Enumeration base type is not numeric.
enum StringEnum { A = "a", B = "b" }
let result = StringEnum.A + 1
