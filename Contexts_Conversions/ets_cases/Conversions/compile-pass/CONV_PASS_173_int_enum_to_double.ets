enum IntegerEnum { A, B, C }

function main(): void {
  let d: double = IntegerEnum.C
  arktest.assertTrue(d == 2.0)
}
