class FieldInheritPass009Base {
  field?: int = 9
}

class FieldInheritPass009Derived extends FieldInheritPass009Base {
  override field?: int = 10
}

arktest.assertEQ(new FieldInheritPass009Derived().field, 10)

