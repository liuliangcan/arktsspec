interface I1 {
  foo1(s: string): string
  foo(s: string): string
}

// @expect-error: ESE0256 Interface has methods
let i1: I1 = {
  foo1(s: string): string {
    return s
  }
}

function main(): void {
  i1.foo1('x')
}
