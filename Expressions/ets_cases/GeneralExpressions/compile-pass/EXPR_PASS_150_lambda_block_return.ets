function main(): void {
  let f = (x: number): number => {
    let y = x + 1
    return y * 2
  }
  arktest.assertTrue(f(3) == 8)
}
