class KnownIssue003Base {
  field: int = 1
}

class KnownIssue003Derived extends KnownIssue003Base {
  override field: int

  constructor() {
    super()
    let init = () => {
      this.field = 2
    }
  }
}

let knownIssue003Value: KnownIssue003Derived = new KnownIssue003Derived()
arktest.assertEQ(knownIssue003Value.field, 2)

