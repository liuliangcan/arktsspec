class KnownIssue004Base {
  field: int = 1
}

class KnownIssue004Derived extends KnownIssue004Base {
  override field: int

  constructor() {
    super()
    if (false) {
      this.field = 2
    }
  }
}

let knownIssue004Value: KnownIssue004Derived = new KnownIssue004Derived()
arktest.assertEQ(knownIssue004Value.field, 2)

