// @expect-error: class instance creation used as method receiver needs parentheses
class C_096 {
  value(): number {
    return 1
  }
}
let value_096 = new C_096.value()
