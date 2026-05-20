// @expect-error: Unresolved static accessor value in StaticFail003Child; static accessors are not inherited from superclasses
class StaticFail003Base {
  private static raw: int = 3

  static get value(): int {
    return StaticFail003Base.raw
  }
}

class StaticFail003Child extends StaticFail003Base {}

function main(): void {
  let v: int = StaticFail003Child.value
}
