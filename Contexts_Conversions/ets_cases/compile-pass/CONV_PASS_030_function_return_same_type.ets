function getNumber(): int {
  return 1
}

function main(): void {
  let result: int = getNumber()
  arktest.assertTrue(result == 1)
}
