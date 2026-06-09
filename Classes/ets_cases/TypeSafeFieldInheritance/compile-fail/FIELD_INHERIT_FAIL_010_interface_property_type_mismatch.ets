interface FieldInheritFail010Interface {
  field: Object
}

class FieldInheritFail010Class implements FieldInheritFail010Interface {
  // @expect-error: ESE0136 Method field(field: String): undefined in FieldInheritFail010Class not overriding any method
  field: string = 'bad'
}
