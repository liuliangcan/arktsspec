class StaticPass003Base {
  private static raw: int = 3

  static get value(): int {
    return StaticPass003Base.raw
  }
}

class StaticPass003Child extends StaticPass003Base {}

function main(): void {
  arktest.assertTrue(StaticPass003Base.value == 3)
}
