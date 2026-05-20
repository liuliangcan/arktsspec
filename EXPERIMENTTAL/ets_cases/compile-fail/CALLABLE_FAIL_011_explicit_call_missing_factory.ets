// @expect-error: Explicit call of $_instantiate requires explicit factory argument
class CallableFail011 {
  static $_instantiate(factory: () => CallableFail011): CallableFail011 {
    return factory()
  }
}

function main(): void {
  CallableFail011.$_instantiate()
}
