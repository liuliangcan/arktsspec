enum IntegerEnum { A, B, C }

function main(): void {
  let n: number = IntegerEnum.B
  arktest.assertTrue(n == 1)
}
