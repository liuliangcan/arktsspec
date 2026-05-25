interface OverrideFieldRuntime001I {
  field: Object
}

class OverrideFieldRuntime001Base {
  field: Object = 1
}

class OverrideFieldRuntime001Derived extends OverrideFieldRuntime001Base implements OverrideFieldRuntime001I {
  override field: Object = 'derived'
}

function main(): void {
  let d: OverrideFieldRuntime001Derived = new OverrideFieldRuntime001Derived()
  let b: OverrideFieldRuntime001Base = d
  let i: OverrideFieldRuntime001I = d

  arktest.assertEQ(d.field as string, 'derived')
  arktest.assertEQ(b.field as string, 'derived')
  arktest.assertEQ(i.field as string, 'derived')
}
