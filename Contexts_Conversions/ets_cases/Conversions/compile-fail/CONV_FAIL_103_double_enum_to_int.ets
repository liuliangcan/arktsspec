// @expect-error: Type 'DoubleEnum' is not assignable to type 'int'.
enum DoubleEnum: double { A = 1.0, B = 2.0 }
let i: int = DoubleEnum.A
