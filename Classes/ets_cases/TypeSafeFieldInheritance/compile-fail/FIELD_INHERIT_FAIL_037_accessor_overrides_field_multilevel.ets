class FieldInheritFail037Root {
  field: int = 37
}

class FieldInheritFail037Middle extends FieldInheritFail037Root {}

class FieldInheritFail037Leaf extends FieldInheritFail037Middle {
  // @expect-error: ESE45073 'field' is defined as a property in class 'FieldInheritFail037Root', but is overridden here in 'FieldInheritFail037Leaf' as an accessor.
  override get field(): int {
    return 37
  }
}
