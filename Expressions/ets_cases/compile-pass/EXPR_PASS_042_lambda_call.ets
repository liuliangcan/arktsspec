function main(): void {
  let add = (a: number, b: number): number => a + b
  let result = add(1, 2)
  arktest.assertTrue(result == 3)
  let immediate = ((x: number) => x * 2)(5)
  arktest.assertTrue(immediate == 10)
}
