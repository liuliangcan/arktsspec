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
