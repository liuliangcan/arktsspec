class FieldInheritFail002Base {}

class FieldInheritFail002Derived extends FieldInheritFail002Base {
  // @expect-error: ESE49702 The 'override' modifier is invalid here because the base class 'FieldInheritFail002Base' does not declare this member.
  override field: int = 2
}
