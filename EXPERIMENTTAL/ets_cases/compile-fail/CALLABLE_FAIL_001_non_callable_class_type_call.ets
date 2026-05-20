// @expect-error: ESE0172 No static $_invoke method and static $_instantiate method in CallableFail001. CallableFail001() is not allowed.
class CallableFail001 {}

function main(): void {
  CallableFail001()
}
