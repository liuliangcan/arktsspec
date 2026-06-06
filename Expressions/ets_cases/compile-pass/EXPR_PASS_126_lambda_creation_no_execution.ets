function main(): void {
  let count: number = 0
  let f = (): number => {
    count += 1
    return count
  }
  arktest.assertTrue(count == 0)
  arktest.assertTrue(f() == 1)
  arktest.assertTrue(count == 1)
}
