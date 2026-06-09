export abstract class FieldInheritPass028Base {
  abstract field: long
}

class FieldInheritPass028Child extends FieldInheritPass028Base {
  override field: long = 123
}

function main(): void {
  let child: FieldInheritPass028Child = new FieldInheritPass028Child()
  arktest.assertEQ(child.field, 123)
  child.field = 456
  arktest.assertEQ(child.field, 456)
}
