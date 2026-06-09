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
  // @expect-error: ESE52491 field in FieldInheritFail031Derived cannot override field in FieldInheritFail031Base because overriding type is not compatible with the base type.
  override field: FieldInheritFail031Box<string> = new FieldInheritFail031Box<string>('derived')
}
