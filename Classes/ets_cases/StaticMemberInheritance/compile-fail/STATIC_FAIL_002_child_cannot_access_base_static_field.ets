// @expect-error: ESE696291 Class static member value must be accessed with the class name StaticFail002Base qualification only.
class StaticFail002Base {
  static value: int = 2
}

class StaticFail002Child extends StaticFail002Base {}

function main(): void {
  let v: int = StaticFail002Child.value
}
