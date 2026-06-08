class FieldInheritFail002Base {}

class FieldInheritFail002Derived extends FieldInheritFail002Base {
  // @expect-error: ESE49702 base class does not declare this member.
  override field: int = 2
}
