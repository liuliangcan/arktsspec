class FieldInheritFail028Base {
  field: string = 'base'
}

class FieldInheritFail028Derived extends FieldInheritFail028Base {
  // @expect-error: ESE52491 string literal type is not the same field type as string.
  override field: 'derived' = 'derived'
}
