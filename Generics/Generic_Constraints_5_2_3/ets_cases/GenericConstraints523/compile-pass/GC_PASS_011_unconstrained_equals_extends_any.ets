class Box1<T> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

class Box2<T extends Any> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

function main(): void {
  let a: Box1<string> = new Box1<string>("ok")
  let b: Box2<string> = new Box2<string>("ok")
  arktest.assertTrue(a.value == b.value)
}
