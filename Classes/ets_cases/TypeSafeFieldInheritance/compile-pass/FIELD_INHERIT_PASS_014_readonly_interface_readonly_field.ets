interface FieldInheritPass014Interface {
  readonly field: int
}

class FieldInheritPass014Class implements FieldInheritPass014Interface {
  readonly field: int = 14
}

let pass014Interface: FieldInheritPass014Interface = new FieldInheritPass014Class()
arktest.assertEQ(pass014Interface.field, 14)

