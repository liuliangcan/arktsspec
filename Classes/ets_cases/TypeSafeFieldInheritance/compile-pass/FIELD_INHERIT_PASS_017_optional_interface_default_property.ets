interface FieldInheritPass017Interface {
  field?: int
}

class FieldInheritPass017Class implements FieldInheritPass017Interface {}

let pass017Value: FieldInheritPass017Interface = new FieldInheritPass017Class()
arktest.assertEQ(pass017Value.field, undefined)

