interface FieldInheritFail019Interface {
  readonly field: int
}

class FieldInheritFail019Class implements FieldInheritFail019Interface {
  field: int = 19
}

let fail019Value: FieldInheritFail019Interface = new FieldInheritFail019Class()
// @expect-error: ESE0209 readonly interface property cannot be assigned through interface reference.
fail019Value.field = 20
