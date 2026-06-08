// @expect-error: too many arguments
class Service_35b {
  process(a: number, b: number): void {}
}
let s = new Service_35b()
s.process(1, 2, 3)
