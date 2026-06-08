interface FieldInheritFail018Interface {
  field: int
}

class FieldInheritFail018Class implements FieldInheritFail018Interface {
  // @expect-error: ESE0215/ESE0337 writable interface property cannot be implemented by readonly field.
  readonly field: int = 18
}
