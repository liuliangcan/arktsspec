class OverrideFieldPass005Base {
  field: int = 5
}

class OverrideFieldPass005Mid extends OverrideFieldPass005Base {
  override field: int = 50
}

class OverrideFieldPass005Derived extends OverrideFieldPass005Mid {
  override field: int = 500
}

function main(): void {
  let d: OverrideFieldPass005Derived = new OverrideFieldPass005Derived()
  let b: OverrideFieldPass005Base = d
  arktest.assertEQ(d.field, 500)
  arktest.assertEQ(b.field, 500)
}
