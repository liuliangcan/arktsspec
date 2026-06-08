class Animal_158 {}
class Dog_158 extends Animal_158 {}
class Cat_158 extends Animal_158 {}

function main(): void {
  let a: Animal_158 = new Cat_158()
  arktest.assertTrue(!(a instanceof Dog_158))
}
