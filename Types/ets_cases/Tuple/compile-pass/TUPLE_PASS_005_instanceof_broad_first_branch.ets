function main(): void {
  let t: [number, number] = [1, 2]
  let x: Tuple = t
  let result: int = 0

  if (x instanceof [number]) {
    result = 1
  } else if (x instanceof [number, number]) {
    result = 2
  }

  arktest.assertTrue(result == 1)
}
