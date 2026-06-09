class FieldInheritFail013Base {
  field: int | string = 13
}

class FieldInheritFail013Derived extends FieldInheritFail013Base {
  // @expect-error: ESE52491 field in FieldInheritFail013Derived cannot override field in FieldInheritFail013Base because overriding type is not compatible with the base type.
  override field: int = 13
}
