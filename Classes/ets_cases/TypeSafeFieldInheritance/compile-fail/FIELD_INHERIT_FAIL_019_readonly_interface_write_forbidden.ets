interface FieldInheritFail019Interface {
  readonly field: int
}

class FieldInheritFail019Class implements FieldInheritFail019Interface {
  field: int = 19
}

let fail019Value: FieldInheritFail019Interface = new FieldInheritFail019Class()
  // @expect-error: ESE0209 Cannot assign to this property because it is readonly.
fail019Value.field = 20
