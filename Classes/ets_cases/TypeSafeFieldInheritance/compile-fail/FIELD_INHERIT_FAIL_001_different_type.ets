class FieldInheritFail001Base {
  field: int = 1
}

class FieldInheritFail001Derived extends FieldInheritFail001Base {
  // @expect-error: ESE52491 overriding type is not compatible with the base type.
  override field: string = 'one'
}
