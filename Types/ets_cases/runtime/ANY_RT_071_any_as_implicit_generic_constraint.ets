// Expected runtime:
// 1
class AnyRt071Box<T> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

console.info(`${new AnyRt071Box<int>(1).value}`)
