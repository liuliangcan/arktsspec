enum ShortBaseEnum: short {
  A = 0,
  B = 1
}

function main(): void {
  let raw: short = ShortBaseEnum.B
  arktest.assertTrue(raw == 1)
}