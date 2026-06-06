function greet(name: string, greeting?: string): string {
  return (greeting ?? "Hello") + ", " + name
}
function main(): void {
  let r1 = greet("Alice")
  arktest.assertTrue(r1 == "Hello, Alice")
  let r2 = greet("Bob", "Hi")
  arktest.assertTrue(r2 == "Hi, Bob")
}
