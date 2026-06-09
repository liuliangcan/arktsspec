interface FieldInheritFail034Interface {
  field: string
}

class FieldInheritFail034Base {
  field: int = 34
}

// @expect-error: ESE985118 Class member field with type Int in FieldInheritFail034Derived cannot implement field with type String property from interface FieldInheritFail034Interface because the implementing return type is not compatible with the interface return type.
class FieldInheritFail034Derived extends FieldInheritFail034Base implements FieldInheritFail034Interface {}
