class FieldInheritFail027Base {
  field: 'base' = 'base'
}

class FieldInheritFail027Derived extends FieldInheritFail027Base {
  // @expect-error: ESE52491 field in FieldInheritFail027Derived cannot override field in FieldInheritFail027Base because overriding type is not compatible with the base type.
  override field: string = 'base'
}
