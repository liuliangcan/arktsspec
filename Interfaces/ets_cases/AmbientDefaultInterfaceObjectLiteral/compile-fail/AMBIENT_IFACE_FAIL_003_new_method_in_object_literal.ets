interface I1 {
  foo1(s: string): string
  foo(s: string): string {
    return s
  }
}

// @expect-error: ESE0065 type I1 has no property named extra
let i1: I1 = {
  foo1(s: string): string {
    return s
  },
  extra(): int {
    return 1
  }
}

function main(): void {
  i1.foo1('x')
}
