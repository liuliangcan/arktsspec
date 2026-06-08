function foo(s: string): int {
  return s.length
}

function main(): void {
  let result: int = foo("hello")
  arktest.assertTrue(result == 5)
}
