interface FieldInheritPass005Interface {
  field: int
}

class FieldInheritPass005Base {
  field: int = 5
}

class FieldInheritPass005Derived extends FieldInheritPass005Base implements FieldInheritPass005Interface {
  override field: int = 6
}

let pass005Value: FieldInheritPass005Interface = new FieldInheritPass005Derived()
arktest.assertEQ(pass005Value.field, 6)

