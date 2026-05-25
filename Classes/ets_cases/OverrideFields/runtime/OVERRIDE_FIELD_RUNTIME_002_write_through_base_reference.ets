interface OverrideFieldRuntime002I {
  field: Object
}

class OverrideFieldRuntime002Base {
  field: Object = 2
}

class OverrideFieldRuntime002Derived extends OverrideFieldRuntime002Base implements OverrideFieldRuntime002I {
  override field: Object = 'initial'
}

function main(): void {
  let d: OverrideFieldRuntime002Derived = new OverrideFieldRuntime002Derived()
  let b: OverrideFieldRuntime002Base = d
  let i: OverrideFieldRuntime002I = d

  b.field = 22
  arktest.assertEQ(d.field as int, 22)
  arktest.assertEQ(i.field as int, 22)

  i.field = 'updated'
  arktest.assertEQ(d.field as string, 'updated')
  arktest.assertEQ(b.field as string, 'updated')
}
