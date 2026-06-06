class Animal_51 {}
class Dog_51 extends Animal_51 {}
function main(): void {
  let d = new Dog_51()
  let isAnimal = d instanceof Animal_51
  arktest.assertTrue(isAnimal)
  let isDog = d instanceof Dog_51
  arktest.assertTrue(isDog)
  let a = new Animal_51()
  let isDog2 = a instanceof Dog_51
  arktest.assertTrue(!isDog2)
}
