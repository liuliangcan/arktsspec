function main(): void {
  let str1: string = "hello"
  let str2: string = 'world'
  arktest.assertTrue(str1 == "hello")
  arktest.assertTrue(str2 == "world")
  let template = `value: ${42}`
  arktest.assertTrue(template == "value: 42")
}
