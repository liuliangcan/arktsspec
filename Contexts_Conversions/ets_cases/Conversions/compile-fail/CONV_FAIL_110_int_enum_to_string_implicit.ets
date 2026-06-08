// @expect-error: Enumeration base type is not string.
enum IntegerEnum { A, B, C }
let s: string = IntegerEnum.A
