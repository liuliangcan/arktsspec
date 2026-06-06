// Expected runtime:
// caught cast error
class Animal_rt {}
class Dog_rt extends Animal_rt {}
class Cat_rt extends Animal_rt {}
let a: Animal_rt = new Cat_rt()
try {
  let d = a as Dog_rt
} catch (e) {
  console.info("caught cast error")
}
