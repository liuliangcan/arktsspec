// @expect-error: Type Int is not compatible with required $_instantiate argument type String
class CallableFail010 {
  static $_instantiate(factory: () => CallableFail010, name: string): CallableFail010 {
    return factory()
  }
}

function main(): void {
  CallableFail010(1)
}
