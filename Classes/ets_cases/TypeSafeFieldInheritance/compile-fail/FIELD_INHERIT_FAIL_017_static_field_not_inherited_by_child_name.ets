class FieldInheritFail017Base {
  static field: int = 17
}

class FieldInheritFail017Derived extends FieldInheritFail017Base {}

  // @expect-error: ESE854298 Class static member field must be accessed with the class name FieldInheritFail017Base qualification only.
let fail017Value: int = FieldInheritFail017Derived.field
