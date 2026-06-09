// Known issue: a non-abstract subclass does not implement an abstract field
// inherited from an exported abstract class, but the compiler accepts it and
// runtime reads the implicitly initialized value.
export abstract class FieldInheritKnownIssue006Base {
  abstract field: int
}

class FieldInheritKnownIssue006Child extends FieldInheritKnownIssue006Base {
}

function main(): void {
  let child: FieldInheritKnownIssue006Child = new FieldInheritKnownIssue006Child()
  arktest.assertEQ(child.field, 0)
}
