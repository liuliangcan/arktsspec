// @expect-error: Type 'StringEnum' is not assignable to type 'int'.
enum StringEnum { A = "a", B = "b" }
let i: int = StringEnum.A
