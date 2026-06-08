// @expect-error: Type 'IntegerEnum' is not assignable to type 'byte'.
enum IntegerEnum { A, B, C }
let b: byte = IntegerEnum.B
