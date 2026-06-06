class Person_21 {
  name: string = ""
  age: number = 0
}
class Point_21 {
  x: number = 0
  y: number = 0
}
function main(): void {
  let p1: Person_21 = { name: "Alice", age: 25 }
  arktest.assertTrue(p1.name == "Alice")
  arktest.assertTrue(p1.age == 25)
  let p2: Person_21 = { name: "Bob", age: 30, }
  arktest.assertTrue(p2.name == "Bob")
  let origin: Point_21 = {}
  arktest.assertTrue(origin.x == 0)
  arktest.assertTrue(origin.y == 0)
}
