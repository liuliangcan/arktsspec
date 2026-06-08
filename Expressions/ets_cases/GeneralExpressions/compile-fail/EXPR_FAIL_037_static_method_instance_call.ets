// @expect-error: static method should be called on class
class Static_37 {
  static method(): void {}
}
let s = new Static_37()
s.method()
