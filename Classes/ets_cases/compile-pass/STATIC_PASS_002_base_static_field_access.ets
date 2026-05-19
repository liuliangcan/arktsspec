class StaticPass002Base {
  static value: int = 2
}

class StaticPass002Child extends StaticPass002Base {}

function main(): void {
  arktest.assertTrue(StaticPass002Base.value == 2)
}
