class FieldInheritPass025Base {
  field!: int

  constructor() {
    this.field = 25
  }
}

class FieldInheritPass025Derived extends FieldInheritPass025Base {
  override field: int = 26
}

arktest.assertEQ(new FieldInheritPass025Derived().field, 26)

