interface FieldInheritRt005Interface {
  field: Object
}

class FieldInheritRt005Base implements FieldInheritRt005Interface {
  field: Object = 'base'
}

class FieldInheritRt005Derived extends FieldInheritRt005Base {
  override field: Object = 'derived'
}

let rt005Base: FieldInheritRt005Base = new FieldInheritRt005Derived()
let rt005Derived: FieldInheritRt005Derived = rt005Base as FieldInheritRt005Derived
let rt005Interface: FieldInheritRt005Interface = rt005Derived

rt005Interface.field = 'updated'

arktest.assertEQ(rt005Base.field, 'updated')
arktest.assertEQ(rt005Derived.field, 'updated')
arktest.assertEQ(rt005Interface.field, 'updated')

