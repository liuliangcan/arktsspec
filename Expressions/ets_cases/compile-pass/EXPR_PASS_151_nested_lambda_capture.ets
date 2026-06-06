function main(): void {
  let base = 2
  let outer = (x: number): (n: number) => number => {
    return (n: number): number => n + x + base
  }
  let add = outer(3)
  arktest.assertTrue(add(4) == 9)
}
