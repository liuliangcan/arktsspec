class OverrideFieldPass004Base {
  field: int = 4
}

class OverrideFieldPass004Derived extends OverrideFieldPass004Base {
  override field: int

  constructor() {
    super()
    this.field = 40
  }
}

function main(): void {
  let d: OverrideFieldPass004Derived = new OverrideFieldPass004Derived()
  arktest.assertEQ(d.field, 40)
}
