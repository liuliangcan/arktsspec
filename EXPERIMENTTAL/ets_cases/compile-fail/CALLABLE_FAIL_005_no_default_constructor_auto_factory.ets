// @expect-error: No parameterless constructor for automatically generated $_instantiate factory
class CallableFail005 {
  constructor(value: int) {}

  static $_instantiate(factory: () => CallableFail005): CallableFail005 {
    return factory()
  }
}

function main(): void {
  CallableFail005()
}
