class CallableFail004Other {}

class CallableFail004 {
  static $_instantiate(factory: () => CallableFail004Other): CallableFail004 {
    return new CallableFail004()
  }
}

function main(): void {
  CallableFail004()
}
