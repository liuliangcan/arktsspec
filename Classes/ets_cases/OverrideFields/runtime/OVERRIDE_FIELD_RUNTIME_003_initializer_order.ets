class OverrideFieldRuntime003Trace {
  static value: string = ''
}

class OverrideFieldRuntime003Base {
  field: int = OverrideFieldRuntime003Base.initBase()

  static initBase(): int {
    OverrideFieldRuntime003Trace.value += 'B'
    return 3
  }
}

class OverrideFieldRuntime003Derived extends OverrideFieldRuntime003Base {
  override field: int = OverrideFieldRuntime003Derived.initDerived()

  static initDerived(): int {
    OverrideFieldRuntime003Trace.value += 'D'
    return 30
  }
}

function main(): void {
  let d: OverrideFieldRuntime003Derived = new OverrideFieldRuntime003Derived()
  arktest.assertEQ(OverrideFieldRuntime003Trace.value, 'BD')
  arktest.assertEQ(d.field, 30)
}
