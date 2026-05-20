// @expect-error: Unresolved static field value in StaticFail002Child; static fields are not inherited from superclasses
class StaticFail002Base {
  static value: int = 2
}

class StaticFail002Child extends StaticFail002Base {}

function main(): void {
  let v: int = StaticFail002Child.value
}
