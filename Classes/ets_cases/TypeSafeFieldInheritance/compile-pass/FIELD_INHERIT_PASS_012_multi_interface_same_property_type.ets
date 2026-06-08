interface FieldInheritPass012I1 {
  field: int
}

interface FieldInheritPass012I2 {
  field: int
}

class FieldInheritPass012Class implements FieldInheritPass012I1, FieldInheritPass012I2 {
  field: int = 12
}

arktest.assertEQ(new FieldInheritPass012Class().field, 12)

