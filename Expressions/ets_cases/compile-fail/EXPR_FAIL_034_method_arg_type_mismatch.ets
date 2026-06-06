// @expect-error: argument type mismatch
class Service_34 {
  process(s: string): void {}
}
let s = new Service_34()
s.process(42)
