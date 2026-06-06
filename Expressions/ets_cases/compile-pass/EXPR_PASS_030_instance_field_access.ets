class Person_30 {
  name: string = ""
  age: number = 0
}
function main(): void {
  let p = new Person_30()
  p.name = "Alice"
  let age = p.age
  arktest.assertTrue(p.name == "Alice")
  arktest.assertTrue(age == 0)
}
