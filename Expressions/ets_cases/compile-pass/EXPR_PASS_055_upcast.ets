class Animal_55 {}
class Dog_55 extends Animal_55 {}
function main(): void {
  let d = new Dog_55()
  let a = d as Animal_55
  arktest.assertTrue(a instanceof Animal_55)
}
