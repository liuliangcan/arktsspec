class FieldInheritPass022Base {
  field: string[] = ['base']
}

class FieldInheritPass022Derived extends FieldInheritPass022Base {
  override field: string[] = ['derived']
}

arktest.assertEQ(new FieldInheritPass022Derived().field[0], 'derived')

