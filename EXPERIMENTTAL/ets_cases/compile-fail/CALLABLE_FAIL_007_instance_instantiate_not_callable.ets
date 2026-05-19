class CallableFail007 {
  $_instantiate(): int {
    return 7
  }
}

function main(): void {
  CallableFail007()
}
