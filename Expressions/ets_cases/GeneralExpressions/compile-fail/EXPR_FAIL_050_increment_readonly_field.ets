// @expect-error: cannot modify readonly field
class ReadOnly_50 {
  readonly x: number = 1
}
let r = new ReadOnly_50()
r.x++
