interface I1 {
  foo1(s: string): string
  foo(s: string): string {
    return s
  }
}

let i1: I1 = {
  foo1(s: string): string {
    return s
  },
  foo(s: string): string {
    return 'override_' + s
  }
}

function main(): void {
  arktest.assertEQ(i1.foo1('foo1'), 'foo1')
  arktest.assertEQ(i1.foo('foo'), 'override_foo')
}
