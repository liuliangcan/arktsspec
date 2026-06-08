enum DuplicateValueEnum {
  First = 1,
  Second = 1,
  Third = 1
}

function main(): void {
  let first: int = DuplicateValueEnum.First
  let second: int = DuplicateValueEnum.Second
  arktest.assertTrue(first == 1 && second == 1)
}