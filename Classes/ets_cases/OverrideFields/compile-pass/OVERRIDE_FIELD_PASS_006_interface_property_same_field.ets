interface OverrideFieldPass006I {
  field: Object
}

class OverrideFieldPass006Base {
  field: Object = 6
}

class OverrideFieldPass006Derived extends OverrideFieldPass006Base implements OverrideFieldPass006I {
  override field: Object = 'six'
}

function main(): void {
  let d: OverrideFieldPass006Derived = new OverrideFieldPass006Derived()
  let b: OverrideFieldPass006Base = d
  let i: OverrideFieldPass006I = d
  arktest.assertEQ(d.field as string, 'six')
  arktest.assertEQ(b.field as string, 'six')
  arktest.assertEQ(i.field as string, 'six')
}
