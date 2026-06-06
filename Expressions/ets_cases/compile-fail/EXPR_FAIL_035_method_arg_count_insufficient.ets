// @expect-error: insufficient arguments
class Service_35a {
  process(a: number, b: number): void {}
}
let s = new Service_35a()
s.process(1)
