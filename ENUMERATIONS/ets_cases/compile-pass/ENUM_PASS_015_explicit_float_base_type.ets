enum FloatBaseEnum: float {
  A = 1.0f,
  B = 2.0f
}

function main(): void {
  let raw: float = FloatBaseEnum.B
  arktest.assertTrue(raw == 2.0f)
}