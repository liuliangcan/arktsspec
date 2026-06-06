function main(): void {
  let str = "hello"
  let first = str[0]
  arktest.assertTrue(first == "h")
  let last = str[str.length - 1]
  arktest.assertTrue(last == "o")
}
