class FieldInheritPass003Base {
  protected field: int = 3
}

class FieldInheritPass003Derived extends FieldInheritPass003Base {
  protected override field: int = 4

  getField(): int {
    return this.field
  }
}

arktest.assertEQ(new FieldInheritPass003Derived().getField(), 4)

