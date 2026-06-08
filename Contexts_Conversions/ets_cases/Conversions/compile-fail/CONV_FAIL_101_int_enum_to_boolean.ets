// @expect-error: Type 'IntegerEnum' is not assignable to type 'boolean'.
enum IntegerEnum { A, B, C }
let b: boolean = IntegerEnum.A
