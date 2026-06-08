interface OverloadPass021I {
  select(p: int): string {
    return 'interface-int'
  }
}

class OverloadPass021Base {
  select(p: number): string {
    return 'base-number'
  }
}

class OverloadPass021Derived extends OverloadPass021Base implements OverloadPass021I {}

function main(): void {
  let v: OverloadPass021Derived = new OverloadPass021Derived()
  arktest.assertEQ(v.select(21), 'base-number')
}
