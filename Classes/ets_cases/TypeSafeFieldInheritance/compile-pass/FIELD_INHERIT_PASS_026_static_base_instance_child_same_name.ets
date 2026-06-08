class FieldInheritPass026Base {
  static field: int = 26
}

class FieldInheritPass026Derived extends FieldInheritPass026Base {
  field: int = 27
}

let pass026Value: FieldInheritPass026Derived = new FieldInheritPass026Derived()
arktest.assertEQ(FieldInheritPass026Base.field, 26)
arktest.assertEQ(pass026Value.field, 27)

