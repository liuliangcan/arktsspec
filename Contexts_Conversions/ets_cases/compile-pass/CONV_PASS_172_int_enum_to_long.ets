enum IntegerEnum { A, B, C }

function main(): void {
  let l: long = IntegerEnum.A
  arktest.assertTrue(l == 0)
}
