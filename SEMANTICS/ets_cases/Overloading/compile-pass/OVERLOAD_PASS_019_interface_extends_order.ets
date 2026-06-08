interface OverloadPass019I1 {
  select(p: number): string
}

interface OverloadPass019I2 {
  select(p: int): string
}

interface OverloadPass019J extends OverloadPass019I1, OverloadPass019I2 {}

class OverloadPass019Impl implements OverloadPass019J {
  select(p: number): string {
    return 'number'
  }

  select(p: int): string {
    return 'int'
  }
}

function main(): void {
  let v: OverloadPass019J = new OverloadPass019Impl()
  arktest.assertEQ(v.select(19), 'number')
}
