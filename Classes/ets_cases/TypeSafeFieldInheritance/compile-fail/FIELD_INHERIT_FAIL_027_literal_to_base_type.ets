class FieldInheritFail027Base {
  field: 'base' = 'base'
}

class FieldInheritFail027Derived extends FieldInheritFail027Base {
  // @expect-error: ESE52491 string is not the same field type as string literal type.
  override field: string = 'base'
}
