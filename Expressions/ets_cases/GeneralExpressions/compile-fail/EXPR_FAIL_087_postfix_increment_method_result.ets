// @expect-error: postfix increment requires a variable
class C_087 {
  value(): number {
    return 1
  }
}
let c_087 = new C_087()
c_087.value()++
