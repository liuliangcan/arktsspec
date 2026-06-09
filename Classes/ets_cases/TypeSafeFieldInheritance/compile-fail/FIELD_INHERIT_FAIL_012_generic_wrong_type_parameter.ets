class FieldInheritFail012Base<T> {
  field: T

  constructor(value: T) {
    this.field = value
  }
}

class FieldInheritFail012Derived<U, V> extends FieldInheritFail012Base<U> {
  // @expect-error: ESE52491 field in FieldInheritFail012Derived cannot override field in FieldInheritFail012Base because overriding type is not compatible with the base type.
  override field: V

  constructor(value: U, other: V) {
    super(value)
    this.field = other
  }
}
