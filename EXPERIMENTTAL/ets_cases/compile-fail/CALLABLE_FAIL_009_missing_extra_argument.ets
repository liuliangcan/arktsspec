// @expect-error: Missing required argument name for $_instantiate type call
class CallableFail009 {
  static $_instantiate(factory: () => CallableFail009, name: string): CallableFail009 {
    return factory()
  }
}

function main(): void {
  CallableFail009()
}
