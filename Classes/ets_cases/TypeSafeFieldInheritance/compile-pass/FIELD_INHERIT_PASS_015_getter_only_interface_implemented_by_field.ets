interface FieldInheritPass015Interface {
  get field(): int
}

class FieldInheritPass015Class implements FieldInheritPass015Interface {
  field: int = 15
}

let pass015Class: FieldInheritPass015Class = new FieldInheritPass015Class()
let pass015Interface: FieldInheritPass015Interface = pass015Class

pass015Class.field = 16
arktest.assertEQ(pass015Interface.field, 16)

