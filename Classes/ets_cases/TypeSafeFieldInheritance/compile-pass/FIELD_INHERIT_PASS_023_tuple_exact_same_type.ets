class FieldInheritPass023Base {
  field: [int, string] = [23, 'base']
}

class FieldInheritPass023Derived extends FieldInheritPass023Base {
  override field: [int, string] = [24, 'derived']
}

arktest.assertEQ(new FieldInheritPass023Derived().field[1], 'derived')

