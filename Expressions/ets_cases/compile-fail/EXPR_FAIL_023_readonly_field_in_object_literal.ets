// @expect-error: cannot set readonly field in object literal
class ReadOnly_23 {
  readonly x: number = 1
}
let r: ReadOnly_23 = { x: 2 }
