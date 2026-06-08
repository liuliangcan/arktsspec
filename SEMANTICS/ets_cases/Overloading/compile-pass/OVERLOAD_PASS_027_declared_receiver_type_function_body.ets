class OverloadPass027Base {
  overload pick { pickNumber, pickString }

  pickNumber(p: number): string {
    return 'base-number'
  }

  pickString(p: string): string {
    return 'base-string'
  }
}

class OverloadPass027Derived extends OverloadPass027Base {
  pickInt(p: int): string {
    return 'derived-int'
  }

  overload pick { pickInt, pickNumber, pickString }
}

function main(): void {
  let derived: OverloadPass027Derived = new OverloadPass027Derived()
  let base: OverloadPass027Base = derived

  arktest.assertEQ(derived.pick(27), 'derived-int')

  // KNOWN_ISSUE: mainstream static language expectation is to use the declared receiver type
  // OverloadPass027Base for overload resolution, so this should select pickNumber(number).
  arktest.assertEQ(base.pick(27), 'base-number')
}
