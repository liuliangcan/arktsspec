function main(): void {
  let tuple: [number, string] = [1, "hello"]
  arktest.assertTrue(tuple[0] == 1)
  arktest.assertTrue(tuple[1] == "hello")
  let tuple2: [int, int, string] = [1, 2, "test"]
  arktest.assertTrue(tuple2.length == 3)
}
