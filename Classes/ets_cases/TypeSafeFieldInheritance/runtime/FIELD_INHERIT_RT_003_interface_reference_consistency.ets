interface FieldInheritRt003Interface {
  field: Object
}

class FieldInheritRt003Base implements FieldInheritRt003Interface {
  field: Object = 'base'
}

class FieldInheritRt003Derived extends FieldInheritRt003Base {
  override field: Object = 'derived'
}

let rt003Derived: FieldInheritRt003Derived = new FieldInheritRt003Derived()
let rt003Interface: FieldInheritRt003Interface = rt003Derived

arktest.assertEQ(rt003Derived.field, 'derived')
arktest.assertEQ(rt003Interface.field, 'derived')

rt003Interface.field = 30
arktest.assertEQ(rt003Derived.field, 30)
arktest.assertEQ(rt003Interface.field, 30)

