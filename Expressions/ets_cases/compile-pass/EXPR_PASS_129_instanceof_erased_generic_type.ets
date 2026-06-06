class Holder_129<T> {
  value: T
  constructor(value: T) {
    this.value = value
  }
}

function main(): void {
  let h = new Holder_129<string>("x")
  arktest.assertTrue(h instanceof Holder_129)
}
