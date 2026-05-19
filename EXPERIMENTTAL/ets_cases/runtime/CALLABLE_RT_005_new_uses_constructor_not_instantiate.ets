// Expected runtime:
// 10
class CallableRt005 {
  value: int = 1

  constructor() {
    this.value = 10
  }

  static $_instantiate(factory: () => CallableRt005): CallableRt005 {
    let x = factory()
    x.value = 20
    return x
  }
}

let x = new CallableRt005()
console.info(`${x.value}`)
