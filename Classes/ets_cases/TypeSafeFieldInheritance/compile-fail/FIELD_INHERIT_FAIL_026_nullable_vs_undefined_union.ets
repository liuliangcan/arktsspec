class FieldInheritFail026Base {
  field: int | null = null
}

class FieldInheritFail026Derived extends FieldInheritFail026Base {
  // @expect-error: ESE52491 field in FieldInheritFail026Derived cannot override field in FieldInheritFail026Base because overriding type is not compatible with the base type.
  override field: int | undefined = 26
}
