// @expect-error: cannot assign to readonly field
class ReadOnly_63 {
  readonly x: number = 1
}
let r = new ReadOnly_63()
r.x = 2
