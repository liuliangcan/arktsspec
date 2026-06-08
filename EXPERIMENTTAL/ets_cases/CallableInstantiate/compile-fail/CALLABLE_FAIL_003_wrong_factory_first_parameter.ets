// @expect-error: ESE0127 No matching call signature for $_instantiate((() => CallableFail003))
class CallableFail003 {
  static $_instantiate(factory: string): CallableFail003 {
    return new CallableFail003()
  }
}

function main(): void {
  CallableFail003()
}
