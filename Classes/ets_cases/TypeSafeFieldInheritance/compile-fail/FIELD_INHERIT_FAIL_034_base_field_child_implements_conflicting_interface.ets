interface FieldInheritFail034Interface {
  field: string
}

class FieldInheritFail034Base {
  field: int = 34
}

// @expect-error: ESE985118 inherited field type is incompatible with implemented interface property.
class FieldInheritFail034Derived extends FieldInheritFail034Base implements FieldInheritFail034Interface {}
