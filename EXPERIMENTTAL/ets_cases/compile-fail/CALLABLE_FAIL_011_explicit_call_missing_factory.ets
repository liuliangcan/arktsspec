// @expect-error: ESE0124 Expected 1 arguments, got 0.
class CallableFail011 {
  static $_instantiate(factory: () => CallableFail011): CallableFail011 {
    return factory()
  }
}

function main(): void {
  CallableFail011.$_instantiate()
}
