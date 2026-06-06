enum IntegerEnum { A, B, C }

function main(): void {
  let result: int = IntegerEnum.B + 1
  arktest.assertTrue(result == 2)
}
