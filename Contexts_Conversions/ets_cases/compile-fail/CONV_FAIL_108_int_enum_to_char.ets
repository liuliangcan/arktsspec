// @expect-error: Type 'IntegerEnum' is not assignable to type 'char'.
enum IntegerEnum { A, B, C }
let c: char = IntegerEnum.A
