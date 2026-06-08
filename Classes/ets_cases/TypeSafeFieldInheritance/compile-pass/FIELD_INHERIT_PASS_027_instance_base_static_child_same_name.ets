class FieldInheritPass027Base {
  field: int = 27
}

class FieldInheritPass027Derived extends FieldInheritPass027Base {
  static field: int = 28
}

let pass027Value: FieldInheritPass027Base = new FieldInheritPass027Derived()
arktest.assertEQ(pass027Value.field, 27)
arktest.assertEQ(FieldInheritPass027Derived.field, 28)

