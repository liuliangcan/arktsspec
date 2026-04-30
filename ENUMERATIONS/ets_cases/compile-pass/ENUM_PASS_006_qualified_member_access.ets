enum QualifiedAccessEnum {
  Red,
  Green
}

function main(): void {
  let chosen: QualifiedAccessEnum = QualifiedAccessEnum.Red
  let raw: int = chosen
  arktest.assertTrue(raw == 0)
}