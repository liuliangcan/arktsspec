class OverloadPass009Base {
  overload pick { pickNumber, pickString }

  pickNumber(p: number): string {
    return 'base-number'
  }

  pickString(p: string): string {
    return 'base-string'
  }
}

class OverloadPass009Derived extends OverloadPass009Base {
  pickInt(p: int): string {
    return 'derived-int'
  }

  overload pick { pickInt, pickNumber, pickString }
}

function main(): void {
  let d: OverloadPass009Derived = new OverloadPass009Derived()
  let b: OverloadPass009Base = d
  arktest.assertEQ(d.pick(9), 'derived-int')
  arktest.assertEQ(b.pick(9), 'base-number')
}
