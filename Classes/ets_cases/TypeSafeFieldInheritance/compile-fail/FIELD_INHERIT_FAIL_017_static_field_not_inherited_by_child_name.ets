class FieldInheritFail017Base {
  static field: int = 17
}

class FieldInheritFail017Derived extends FieldInheritFail017Base {}

// @expect-error: ESE854298 superclass static field must be accessed with base class qualification.
let fail017Value: int = FieldInheritFail017Derived.field
