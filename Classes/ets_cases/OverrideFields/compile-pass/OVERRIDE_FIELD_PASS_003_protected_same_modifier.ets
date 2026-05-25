class OverrideFieldPass003Base {
  protected field: int = 3

  getField(): int {
    return this.field
  }
}

class OverrideFieldPass003Derived extends OverrideFieldPass003Base {
  protected override field: int = 30
}

function main(): void {
  let d: OverrideFieldPass003Derived = new OverrideFieldPass003Derived()
  arktest.assertEQ(d.getField(), 30)
}
