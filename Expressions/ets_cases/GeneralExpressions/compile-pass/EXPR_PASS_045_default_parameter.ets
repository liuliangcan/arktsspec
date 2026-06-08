function greet(name: string, greeting: string = "Hello"): string {
  return greeting + ", " + name
}
function main(): void {
  let r1 = greet("Alice")
  arktest.assertTrue(r1 == "Hello, Alice")
  let r2 = greet("Bob", "Hi")
  arktest.assertTrue(r2 == "Hi, Bob")
}
