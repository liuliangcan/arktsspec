class FieldInheritRt002Base {
  field: Object = 'base'
}

class FieldInheritRt002Derived extends FieldInheritRt002Base {
  override field: Object = 'derived'
}

let rt002Derived: FieldInheritRt002Derived = new FieldInheritRt002Derived()
let rt002Base: FieldInheritRt002Base = rt002Derived

rt002Base.field = 20

arktest.assertEQ(rt002Base.field, 20)
arktest.assertEQ(rt002Derived.field, 20)

