function main(): void {
  let add = (a: number, b: number): number => a + b
  let result = add(1, 2)
  arktest.assertTrue(result == 3)
  let getVal = (): number => 42
  arktest.assertTrue(getVal() == 42)
  let log = (s: string): void => {}
  log("test")
  arktest.assertTrue(true)
}
