class FieldInheritFail037Root {
  field: int = 37
}

class FieldInheritFail037Middle extends FieldInheritFail037Root {}

class FieldInheritFail037Leaf extends FieldInheritFail037Middle {
  // @expect-error: ESE45073 accessor cannot override inherited field through superclass chain.
  override get field(): int {
    return 37
  }
}
