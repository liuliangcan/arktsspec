// @expect-error: Type CallableFail001 is not callable; class has neither static $_invoke nor static $_instantiate
class CallableFail001 {}

function main(): void {
  CallableFail001()
}
