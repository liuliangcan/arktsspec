// @expect-error: ESE0127 No matching construct signature for CallableFail005()
class CallableFail005 {
  constructor(value: int) {}

  static $_instantiate(factory: () => CallableFail005): CallableFail005 {
    return factory()
  }
}

function main(): void {
  CallableFail005()
}
