function main(): void {
  let multiLine = `Line 1
Line 2
Line 3`
  arktest.assertTrue(multiLine.length > 0)
  arktest.assertTrue(multiLine.indexOf("Line 2") >= 0)
}
