class FieldInheritFail031Box<T> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

class FieldInheritFail031Base {
  field: FieldInheritFail031Box<Object> = new FieldInheritFail031Box<Object>('base')
}

class FieldInheritFail031Derived extends FieldInheritFail031Base {
  // @expect-error: ESE52491 different generic instantiation is not the same field type.
  override field: FieldInheritFail031Box<string> = new FieldInheritFail031Box<string>('derived')
}
