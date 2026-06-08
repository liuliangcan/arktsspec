// @expect-error: ESE0046 Type 'Int' is not compatible with type 'String' at index 2
class CallableFail010 {
  static $_instantiate(factory: () => CallableFail010, name: string): CallableFail010 {
    return factory()
  }
}

function main(): void {
  CallableFail010(1)
}
