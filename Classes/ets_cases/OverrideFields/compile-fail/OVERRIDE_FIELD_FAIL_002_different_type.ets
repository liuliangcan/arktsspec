class OverrideFieldFail002Base {
  field: int = 2
}

class OverrideFieldFail002Derived extends OverrideFieldFail002Base {
  // @expect-error: ESE52491 field in OverrideFieldFail002Derived cannot override field in OverrideFieldFail002Base because overriding type is not compatible with the base type.
  override field: string = 'two'
}
