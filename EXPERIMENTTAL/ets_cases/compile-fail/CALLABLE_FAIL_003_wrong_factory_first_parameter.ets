class CallableFail003 {
  static $_instantiate(factory: string): CallableFail003 {
    return new CallableFail003()
  }
}

function main(): void {
  CallableFail003()
}
