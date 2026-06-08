// @expect-error: this?. is a compile-time error
class ThisOptional_071 {
  value: number = 1
  test(): number | undefined {
    return this?.value
  }
}
