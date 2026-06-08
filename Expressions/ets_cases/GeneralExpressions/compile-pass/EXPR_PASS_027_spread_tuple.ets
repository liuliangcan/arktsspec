function main(): void {
  let tuple: [number, string] = [1, "a"]
  let expanded = [...tuple, true]
  arktest.assertTrue(expanded.length == 3)
  arktest.assertTrue(expanded[0] == 1)
  arktest.assertTrue(expanded[1] == "a")
}
