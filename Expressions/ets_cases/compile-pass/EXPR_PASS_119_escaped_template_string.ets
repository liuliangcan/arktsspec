function main(): void {
  let escaped = `Backtick: \`, Dollar: \$`
  arktest.assertTrue(escaped.indexOf("`") >= 0)
  arktest.assertTrue(escaped.indexOf("$") >= 0)
}
