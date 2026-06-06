enum DoubleEnum: double { A = 1.0, B = 2.0, C = 3.141592653589 }

function main(): void {
  let d: double = DoubleEnum.A
  arktest.assertTrue(d == 1.0)
}
