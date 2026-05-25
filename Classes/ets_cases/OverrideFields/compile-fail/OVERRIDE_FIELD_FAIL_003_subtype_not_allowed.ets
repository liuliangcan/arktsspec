class OverrideFieldFail003Base {
  field: Object = new Object()
}

class OverrideFieldFail003Derived extends OverrideFieldFail003Base {
  // @expect-error: ESE52491 field in OverrideFieldFail003Derived cannot override field in OverrideFieldFail003Base because overriding type is not compatible with the base type.
  override field: string = 'three'
}
