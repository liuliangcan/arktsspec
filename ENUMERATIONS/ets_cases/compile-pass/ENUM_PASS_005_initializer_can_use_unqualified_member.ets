enum DefaultColorEnum {
  Red,
  Green,
  Blue,
  Default = Red
}

function main(): void {
  let defaultColor: int = DefaultColorEnum.Default
  arktest.assertTrue(defaultColor == 0)
}