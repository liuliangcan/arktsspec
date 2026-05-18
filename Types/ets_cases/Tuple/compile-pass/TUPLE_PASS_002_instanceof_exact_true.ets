function main(): void {
  let t: [number, number] = [1, 2]
  let x: Tuple = t
  arktest.assertTrue(x instanceof [number, number])
}
