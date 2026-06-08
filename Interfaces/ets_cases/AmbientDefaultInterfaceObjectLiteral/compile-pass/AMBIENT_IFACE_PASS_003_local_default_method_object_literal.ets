interface I1 {
  foo1(s: string): string
  foo(s: string): string {
    return s
  }
}

interface I2 {
  foo(s: string): string {
    return s
  }
  foo2(s: int): int
}

let i11: I1 = {
  foo1(s: string): string {
    return s
  }
}

let i12: I1 = {
  foo1: (s: string): string => {
    return s
  }
}

let i21: I2 = {
  foo2(s: int): int {
    return s
  }
}

let i22: I2 = {
  foo2: (s: int): int => {
    return s
  }
}

function main(): void {
  arktest.assertEQ(i11.foo('Ifoo'), 'Ifoo')
  arktest.assertEQ(i12.foo('Ifoo'), 'Ifoo')
  arktest.assertEQ(i21.foo('Ifoo21'), 'Ifoo21')
  arktest.assertEQ(i22.foo('Ifoo22'), 'Ifoo22')
}
