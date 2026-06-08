// @expect-error: ESE0091 Type 'CallableFail004' is not compatible with the enclosing method's return type 'CallableFail004Other'
class CallableFail004Other {}

class CallableFail004 {
  static $_instantiate(factory: () => CallableFail004Other): CallableFail004 {
    return new CallableFail004()
  }
}

function main(): void {
  CallableFail004()
}
