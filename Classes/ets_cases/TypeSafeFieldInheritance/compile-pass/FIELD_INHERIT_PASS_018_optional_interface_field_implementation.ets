interface FieldInheritPass018Interface {
  field?: int
}

class FieldInheritPass018Class implements FieldInheritPass018Interface {
  field?: int = 18
}

let pass018Value: FieldInheritPass018Interface = new FieldInheritPass018Class()
arktest.assertEQ(pass018Value.field, 18)

