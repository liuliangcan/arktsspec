class FieldInheritFail025Base {
  field: int = 25
}

class FieldInheritFail025Derived extends FieldInheritFail025Base {
  // @expect-error: ESE52491 field in FieldInheritFail025Derived cannot override field in FieldInheritFail025Base because overriding type is not compatible with the base type.
  override field: int | null = 25
}
