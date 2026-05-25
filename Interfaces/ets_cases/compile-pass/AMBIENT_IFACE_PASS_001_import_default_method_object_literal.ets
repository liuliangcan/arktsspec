import { I1, I2 } from './AMBIENT_IFACE_PASS_001_declare.d.ets'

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
  arktest.assertEQ(i11.foo1('Ifoo11'), 'Ifoo11')
  arktest.assertEQ(i12.foo('Ifoo'), 'Ifoo')
  arktest.assertEQ(i12.foo1('Ifoo12'), 'Ifoo12')
  arktest.assertEQ(i21.foo('Ifoo21'), 'Ifoo21')
  arktest.assertEQ(i21.foo2(21), 21)
  arktest.assertEQ(i22.foo('Ifoo22'), 'Ifoo22')
  arktest.assertEQ(i22.foo2(22), 22)
}
