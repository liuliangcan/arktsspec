// @expect-error: super?. is a compile-time error
class SuperBase_072 {
  value: number = 1
}

class SuperChild_072 extends SuperBase_072 {
  test(): number | undefined {
    return super?.value
  }
}
