function main(): void {
  let t: [number, string] = [1, "a"]
  let x: Tuple = t
  arktest.assertFalse(x instanceof [number, number])
}
