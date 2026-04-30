class AnyPass070Box<T extends Any> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

function main(): void {
  let box = new AnyPass070Box<int>(1)
  arktest.assertTrue(box.value == 1)
}
