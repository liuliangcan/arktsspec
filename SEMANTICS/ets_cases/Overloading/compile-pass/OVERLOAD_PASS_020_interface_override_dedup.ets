interface OverloadPass020I1 {
  select(p: number): string
}

interface OverloadPass020I2 {
  select(p: string): string
  select(p: boolean): string
}

interface OverloadPass020K extends OverloadPass020I1, OverloadPass020I2 {
  select(p: string): string
}

class OverloadPass020Impl implements OverloadPass020K {
  select(p: number): string {
    return 'number'
  }

  select(p: string): string {
    return 'string'
  }

  select(p: boolean): string {
    return 'boolean'
  }
}

function main(): void {
  let v: OverloadPass020K = new OverloadPass020Impl()
  arktest.assertEQ(v.select('ark'), 'string')
  arktest.assertEQ(v.select(20), 'number')
  arktest.assertEQ(v.select(true), 'boolean')
}
