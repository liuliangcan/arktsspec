class FieldInheritFail014Base {
  field?: int = 14
}

class FieldInheritFail014Derived extends FieldInheritFail014Base {
  // @expect-error: ESE52491 optional field type is not the same as required field type.
  override field: int = 14
}
