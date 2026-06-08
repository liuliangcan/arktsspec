interface FieldInheritPass016Interface {
  set field(value: int)
}

class FieldInheritPass016Class implements FieldInheritPass016Interface {
  field: int = 0
}

let pass016Class: FieldInheritPass016Class = new FieldInheritPass016Class()
let pass016Interface: FieldInheritPass016Interface = pass016Class

pass016Interface.field = 16
arktest.assertEQ(pass016Class.field, 16)

