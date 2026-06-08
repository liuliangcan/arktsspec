enum BasicColor {
  Red,
  Green,
  Blue
}

function main(): void {
  let current: BasicColor = BasicColor.Green
  let asInt: int = current
  arktest.assertTrue(asInt == 1)
}