class FieldInheritRt001Base {
  field: Object = 5
}

class FieldInheritRt001Derived extends FieldInheritRt001Base {
  override field: Object = 'abc'
}

let rt001Derived: FieldInheritRt001Derived = new FieldInheritRt001Derived()
let rt001Base: FieldInheritRt001Base = rt001Derived

arktest.assertEQ(rt001Derived.field, 'abc')
arktest.assertEQ(rt001Base.field, 'abc')

