class Person_63 {
  name?: string
}
function main(): void {
  let p: Person_63 | null = new Person_63()
  p!.name = "Alice"
  let name = p!.name!
  arktest.assertTrue(name == "Alice")
}
