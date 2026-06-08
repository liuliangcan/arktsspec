// @expect-error: method call result is not assignable
class C_086 {
  value(): number {
    return 1
  }
}
let c_086 = new C_086()
c_086.value() = 2
