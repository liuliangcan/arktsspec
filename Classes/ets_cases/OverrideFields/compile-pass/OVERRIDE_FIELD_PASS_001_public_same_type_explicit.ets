class OverrideFieldPass001Base {
  field: int = 1
}

class OverrideFieldPass001Derived extends OverrideFieldPass001Base {
  override field: int = 2
}

function main(): void {
  let d: OverrideFieldPass001Derived = new OverrideFieldPass001Derived()
  let b: OverrideFieldPass001Base = d
  arktest.assertEQ(d.field, 2)
  arktest.assertEQ(b.field, 2)
}
