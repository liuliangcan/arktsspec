// Expected runtime:
// 1
class AnyRt070Box<T extends Any> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

console.info(`${new AnyRt070Box<int>(1).value}`)
