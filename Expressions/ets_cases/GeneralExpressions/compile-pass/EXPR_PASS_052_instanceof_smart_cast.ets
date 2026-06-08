class Animal_52 {
  name: string = ""
}
class Dog_52 extends Animal_52 {
  bark(): void {}
}
function process(a: Animal_52): void {
  if (a instanceof Dog_52) {
    a.bark()
  }
}
function main(): void {
  let d = new Dog_52()
  process(d)
  arktest.assertTrue(true)
}
