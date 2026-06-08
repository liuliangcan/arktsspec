class FieldInheritPass001Base {
  field: int = 1
}

class FieldInheritPass001Derived extends FieldInheritPass001Base {
  override field: int = 2
}

export function runFieldInheritPass001(): int {
  let d: FieldInheritPass001Derived = new FieldInheritPass001Derived()
  return d.field
}

arktest.assertEQ(runFieldInheritPass001(), 2)

