interface FieldInheritPass006Interface {
  field: string
}

class FieldInheritPass006Base implements FieldInheritPass006Interface {
  field: string = 'base'
}

class FieldInheritPass006Derived extends FieldInheritPass006Base {}

let pass006Value: FieldInheritPass006Interface = new FieldInheritPass006Derived()
arktest.assertEQ(pass006Value.field, 'base')

