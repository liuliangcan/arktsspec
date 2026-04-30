function id(x: Any): Any {
  return x
}

function main(): void {
  arktest.assertTrue(id(1) == 1)
  arktest.assertTrue(id("a") == "a")
}
