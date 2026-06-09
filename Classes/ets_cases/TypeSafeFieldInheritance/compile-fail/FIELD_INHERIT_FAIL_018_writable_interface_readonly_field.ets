interface FieldInheritFail018Interface {
  field: int
}

class FieldInheritFail018Class implements FieldInheritFail018Interface {
  // @expect-error: ESE0215 Class FieldInheritFail018Class cannot implement interface FieldInheritFail018Interface because the declaration type for field field is not compatible with the declaration type required by the interface.
  readonly field: int = 18
}
