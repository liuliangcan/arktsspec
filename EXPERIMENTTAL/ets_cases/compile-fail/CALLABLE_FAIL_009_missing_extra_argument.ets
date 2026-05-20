// @expect-error: ESE0124 Expected 2 arguments, got 1.
class CallableFail009 {
  static $_instantiate(factory: () => CallableFail009, name: string): CallableFail009 {
    return factory()
  }
}

function main(): void {
  CallableFail009()
}
