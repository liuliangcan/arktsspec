// @expect-error: cannot assign to readonly field
class ReadOnly_32 {
  readonly x: number = 1
}
let r = new ReadOnly_32()
r.x = 2
