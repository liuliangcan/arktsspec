class FieldInheritFail030Base {
  field: [int] = [30]
}

class FieldInheritFail030Derived extends FieldInheritFail030Base {
  // @expect-error: ESE52491 field in FieldInheritFail030Derived cannot override field in FieldInheritFail030Base because overriding type is not compatible with the base type.
  override field: [int, int] = [30, 31]
}
