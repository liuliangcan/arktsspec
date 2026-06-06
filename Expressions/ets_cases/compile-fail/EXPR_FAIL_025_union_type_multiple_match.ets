// @expect-error: object literal matches multiple types in union
class A_25 { x: number = 0 }
class B_25 { x: number = 0 }
let obj: A_25 | B_25 = { x: 1 }
