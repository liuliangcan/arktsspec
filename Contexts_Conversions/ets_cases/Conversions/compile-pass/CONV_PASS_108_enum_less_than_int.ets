enum IntegerEnum { A, B, C }

function main(): void {
  let result: boolean = IntegerEnum.A < 5
  arktest.assertTrue(result == true)
}
