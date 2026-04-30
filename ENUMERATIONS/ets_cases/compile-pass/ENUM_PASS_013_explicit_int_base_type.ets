enum IntBaseEnum: int {
  A = 0,
  B = 1
}

function main(): void {
  let raw: int = IntBaseEnum.B
  arktest.assertTrue(raw == 1)
}