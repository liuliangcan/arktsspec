// @expect-error: Wrong $_instantiate factory return type; factory must return the declaring class type CallableFail004
class CallableFail004Other {}

class CallableFail004 {
  static $_instantiate(factory: () => CallableFail004Other): CallableFail004 {
    return new CallableFail004()
  }
}

function main(): void {
  CallableFail004()
}
