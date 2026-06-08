// @expect-error: chaining operator is not allowed for static methods
class C_081 {
  static make(): number {
    return 1
  }
}
let value_081 = C_081?.make()
