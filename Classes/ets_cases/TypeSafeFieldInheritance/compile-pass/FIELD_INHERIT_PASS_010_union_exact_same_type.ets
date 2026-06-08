class FieldInheritPass010Base {
  field: int | string = 10
}

class FieldInheritPass010Derived extends FieldInheritPass010Base {
  override field: int | string = 'ten'
}

arktest.assertEQ(new FieldInheritPass010Derived().field, 'ten')

