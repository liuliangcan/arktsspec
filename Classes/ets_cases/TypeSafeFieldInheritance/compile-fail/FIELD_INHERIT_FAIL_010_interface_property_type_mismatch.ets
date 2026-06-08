interface FieldInheritFail010Interface {
  field: Object
}

class FieldInheritFail010Class implements FieldInheritFail010Interface {
  // @expect-error: ESE0136 field implementation type is not compatible with the interface property.
  field: string = 'bad'
}
