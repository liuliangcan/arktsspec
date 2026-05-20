// @expect-error: ESE0172 No static $_invoke method and static $_instantiate method in CallableFail007. CallableFail007() is not allowed.
class CallableFail007 {
  $_instantiate(): int {
    return 7
  }
}

function main(): void {
  CallableFail007()
}
