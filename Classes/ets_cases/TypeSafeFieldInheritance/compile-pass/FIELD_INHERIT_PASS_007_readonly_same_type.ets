class FieldInheritPass007Base {
  readonly field: int = 7
}

class FieldInheritPass007Derived extends FieldInheritPass007Base {
  override readonly field: int = 8
}

arktest.assertEQ(new FieldInheritPass007Derived().field, 8)

