enum IntegerEnum { A, B, C }

function main(): void {
  let v: int = IntegerEnum.B
  arktest.assertTrue(v == 1)
}
