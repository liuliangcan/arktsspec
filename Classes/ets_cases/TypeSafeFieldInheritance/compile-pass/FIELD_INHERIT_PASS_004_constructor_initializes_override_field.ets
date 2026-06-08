class FieldInheritPass004Base {
  field: Object = 1
}

class FieldInheritPass004Derived extends FieldInheritPass004Base {
  override field: Object

  constructor() {
    super()
    this.field = 'derived'
  }
}

arktest.assertEQ(new FieldInheritPass004Derived().field, 'derived')

