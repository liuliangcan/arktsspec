class FieldInheritPass024Base {
  field: int = 24
}

class FieldInheritPass024Derived extends FieldInheritPass024Base {
  override field!: int

  constructor() {
    super()
    this.field = 25
  }
}

arktest.assertEQ(new FieldInheritPass024Derived().field, 25)

