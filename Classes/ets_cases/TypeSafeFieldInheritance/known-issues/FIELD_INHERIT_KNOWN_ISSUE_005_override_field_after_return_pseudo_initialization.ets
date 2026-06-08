class KnownIssue005Base {
  field: int = 1
}

class KnownIssue005Derived extends KnownIssue005Base {
  override field: int

  constructor() {
    super()
    return
    this.field = 2
  }
}

let knownIssue005Value: KnownIssue005Derived = new KnownIssue005Derived()
arktest.assertEQ(knownIssue005Value.field, 2)

