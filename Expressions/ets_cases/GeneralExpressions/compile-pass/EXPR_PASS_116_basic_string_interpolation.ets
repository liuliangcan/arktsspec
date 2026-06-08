function main(): void {
  let name = "Alice"
  let greeting = `Hello, ${name}!`
  arktest.assertTrue(greeting == "Hello, Alice!")
  let a = 5
  let b = 3
  let expr = `${a} + ${b} = ${a + b}`
  arktest.assertTrue(expr == "5 + 3 = 8")
}
