function pick(flag: boolean): Any {
  if (flag) {
    return 1
  }
  return "a"
}

function main(): void {
  arktest.assertTrue(pick(true) == 1)
  arktest.assertTrue(pick(false) == "a")
}
