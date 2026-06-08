class KnownIssue001Base<T> {
  field: T

  constructor(value: T) {
    this.field = value
  }
}

class KnownIssue001Derived extends KnownIssue001Base<string> {
  field: string = 'derived'

  constructor() {
    super('base')
  }
}

let knownIssue001Derived: KnownIssue001Derived = new KnownIssue001Derived()
let knownIssue001Base: KnownIssue001Base<string> = knownIssue001Derived

arktest.assertEQ(knownIssue001Derived.field, 'derived')
arktest.assertEQ(knownIssue001Base.field, 'derived')

