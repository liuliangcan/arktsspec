class FieldInheritRt006Root {
  field: Object = 'root'
}

class FieldInheritRt006Middle extends FieldInheritRt006Root {}

class FieldInheritRt006Leaf extends FieldInheritRt006Middle {
  override field: Object = 'leaf'
}

let rt006Leaf: FieldInheritRt006Leaf = new FieldInheritRt006Leaf()
let rt006Root: FieldInheritRt006Root = rt006Leaf

arktest.assertEQ(rt006Leaf.field, 'leaf')
arktest.assertEQ(rt006Root.field, 'leaf')

