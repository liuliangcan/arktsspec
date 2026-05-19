class CallableFail005 {
  constructor(value: int) {}

  static $_instantiate(factory: () => CallableFail005): CallableFail005 {
    return factory()
  }
}

function main(): void {
  CallableFail005()
}
