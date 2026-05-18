function main(): void {
  let t: [number] = [1]
  let x: Tuple = t
  arktest.assertFalse(x instanceof [number, number])
}
