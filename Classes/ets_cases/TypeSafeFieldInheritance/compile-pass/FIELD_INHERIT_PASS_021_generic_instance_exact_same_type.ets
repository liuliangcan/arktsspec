class FieldInheritPass021Box<T> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

class FieldInheritPass021Base {
  field: FieldInheritPass021Box<string> = new FieldInheritPass021Box<string>('base')
}

class FieldInheritPass021Derived extends FieldInheritPass021Base {
  override field: FieldInheritPass021Box<string> = new FieldInheritPass021Box<string>('derived')
}

arktest.assertEQ(new FieldInheritPass021Derived().field.value, 'derived')

