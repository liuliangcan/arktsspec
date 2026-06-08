class FieldInheritPass011Root {
  field: int = 11
}

class FieldInheritPass011Middle extends FieldInheritPass011Root {
  override field: int = 12
}

class FieldInheritPass011Leaf extends FieldInheritPass011Middle {
  override field: int = 13
}

arktest.assertEQ(new FieldInheritPass011Leaf().field, 13)

