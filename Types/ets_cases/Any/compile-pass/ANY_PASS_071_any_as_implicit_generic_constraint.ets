class AnyPass071Box<T> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

function main(): void {
  let box = new AnyPass071Box<int>(1)
  arktest.assertTrue(box.value == 1)
}
