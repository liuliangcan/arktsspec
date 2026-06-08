interface FieldInheritPass013Interface {
  readonly field: int
}

class FieldInheritPass013Class implements FieldInheritPass013Interface {
  field: int = 13
}

let pass013Class: FieldInheritPass013Class = new FieldInheritPass013Class()
let pass013Interface: FieldInheritPass013Interface = pass013Class

pass013Class.field = 14
arktest.assertEQ(pass013Interface.field, 14)

