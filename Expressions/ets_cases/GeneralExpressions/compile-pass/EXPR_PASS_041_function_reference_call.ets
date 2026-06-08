function greet(name: string): string {
  return "Hello, " + name
}
function main(): void {
  let f = greet
  let message = f("World")
  arktest.assertTrue(message == "Hello, World")
}
