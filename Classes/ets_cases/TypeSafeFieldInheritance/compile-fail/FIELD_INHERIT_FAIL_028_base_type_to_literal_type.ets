class FieldInheritFail028Base {
  field: string = 'base'
}

class FieldInheritFail028Derived extends FieldInheritFail028Base {
  // @expect-error: ESE52491 field in FieldInheritFail028Derived cannot override field in FieldInheritFail028Base because overriding type is not compatible with the base type.
  override field: 'derived' = 'derived'
}
