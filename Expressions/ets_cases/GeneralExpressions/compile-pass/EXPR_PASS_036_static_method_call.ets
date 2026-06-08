class Math_36 {
  static add(a: number, b: number): number {
    return a + b
  }
}
function main(): void {
  let result = Math_36.add(1, 2)
  arktest.assertTrue(result == 3)
}
