class FieldInheritFail012Base<T> {
  field: T

  constructor(value: T) {
    this.field = value
  }
}

class FieldInheritFail012Derived<U, V> extends FieldInheritFail012Base<U> {
  // @expect-error: ESE52491 overriding type is not compatible after generic substitution.
  override field: V

  constructor(value: U, other: V) {
    super(value)
    this.field = other
  }
}
