// @expect-error: safe field access cannot be used as assignment target
class C_080 {
  value: number = 0
}
let c_080: C_080 | null = new C_080()
c_080?.value = 1
