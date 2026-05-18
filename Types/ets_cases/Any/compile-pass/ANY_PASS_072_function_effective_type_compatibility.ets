function main(): void {
  let f: Function = (x: int, y: string): boolean => { return x > 0 && y.length > 0 }
  arktest.assertTrue(f != null)
}
