class FieldInheritPass019Base {
  field!: int
}

class FieldInheritPass019Derived extends FieldInheritPass019Base {
  override field!: int

  constructor() {
    super()
    this.field = 19
  }
}

arktest.assertEQ(new FieldInheritPass019Derived().field, 19)

