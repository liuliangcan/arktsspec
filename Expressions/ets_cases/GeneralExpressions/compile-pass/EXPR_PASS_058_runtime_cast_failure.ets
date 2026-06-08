class Animal_58 {}
class Dog_58 extends Animal_58 {}
class Cat_58 extends Animal_58 {}
function main(): void {
  let a: Animal_58 = new Cat_58()
  try {
    let d = a as Dog_58
    arktest.assertTrue(false)
  } catch (e) {
    arktest.assertTrue(true)
  }
}
