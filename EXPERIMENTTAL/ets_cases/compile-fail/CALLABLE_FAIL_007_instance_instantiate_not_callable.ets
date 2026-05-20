// @expect-error: Type CallableFail007 is not callable; instance $_instantiate does not make a class callable
class CallableFail007 {
  $_instantiate(): int {
    return 7
  }
}

function main(): void {
  CallableFail007()
}
