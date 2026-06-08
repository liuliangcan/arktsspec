class Calculator_35 {
  add(a: number, b: number): number {
    return a + b
  }
}
function main(): void {
  let calc = new Calculator_35()
  let result = calc.add(1, 2)
  arktest.assertTrue(result == 3)
}
