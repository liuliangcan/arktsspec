class KnownIssue002Base<T> {
  field: T

  constructor(value: T) {
    this.field = value
  }
}

class KnownIssue002Derived extends KnownIssue002Base<string> {
  override field: string = 'derived'

  constructor() {
    super('base')
  }
}

let knownIssue002Derived: KnownIssue002Derived = new KnownIssue002Derived()
let knownIssue002Base: KnownIssue002Base<string> = knownIssue002Derived

arktest.assertEQ(knownIssue002Derived.field, 'derived')
arktest.assertEQ(knownIssue002Base.field, 'derived')

