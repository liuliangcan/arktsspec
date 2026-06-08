function add(a: number, b: number): number {
  return a + b
}
function main(): void {
  let result = add(1, 2)
  arktest.assertTrue(result == 3)
}
