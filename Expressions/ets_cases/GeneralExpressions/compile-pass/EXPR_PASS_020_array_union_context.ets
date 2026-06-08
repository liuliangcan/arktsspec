function main(): void {
  let union1: string[] | [int, int] = [1, 2]
  arktest.assertTrue(true)
  let union2: string[] | [int, string] = [1, "a"]
  arktest.assertTrue(true)
}
