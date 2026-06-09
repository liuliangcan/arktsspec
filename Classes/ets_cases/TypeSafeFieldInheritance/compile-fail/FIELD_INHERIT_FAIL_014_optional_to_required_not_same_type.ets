class FieldInheritFail014Base {
  field?: int = 14
}

class FieldInheritFail014Derived extends FieldInheritFail014Base {
  // @expect-error: ESE52491 field in FieldInheritFail014Derived cannot override field in FieldInheritFail014Base because overriding type is not compatible with the base type.
  override field: int = 14
}
