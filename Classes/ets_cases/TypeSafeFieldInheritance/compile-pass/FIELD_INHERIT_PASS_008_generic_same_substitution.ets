class FieldInheritPass008Base<T> {
  field: T

  constructor(value: T) {
    this.field = value
  }
}

class FieldInheritPass008Derived<U> extends FieldInheritPass008Base<U> {
  override field: U

  constructor(value: U) {
    super(value)
    this.field = value
  }
}

let pass008Value: FieldInheritPass008Derived<string> = new FieldInheritPass008Derived<string>('generic')
arktest.assertEQ(pass008Value.field, 'generic')

