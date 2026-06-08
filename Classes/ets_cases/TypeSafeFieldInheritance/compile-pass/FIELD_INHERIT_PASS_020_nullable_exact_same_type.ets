class FieldInheritPass020Base {
  field: string | null = null
}

class FieldInheritPass020Derived extends FieldInheritPass020Base {
  override field: string | null = 'twenty'
}

arktest.assertEQ(new FieldInheritPass020Derived().field, 'twenty')

