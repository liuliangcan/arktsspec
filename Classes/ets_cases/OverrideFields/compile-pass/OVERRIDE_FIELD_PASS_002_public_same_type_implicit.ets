class OverrideFieldPass002Base {
  field: int = 1
}

class OverrideFieldPass002Derived extends OverrideFieldPass002Base {
  field: int = 2
}

function main(): void {
  let d: OverrideFieldPass002Derived = new OverrideFieldPass002Derived()
  arktest.assertEQ(d.field, 2)
}
