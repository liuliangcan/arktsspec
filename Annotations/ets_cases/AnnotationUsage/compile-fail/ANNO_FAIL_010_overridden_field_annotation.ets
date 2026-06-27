@interface AnnoFail010Mark {}

class AnnoFail010Base {
  field: int = 1
}

class AnnoFail010Derived extends AnnoFail010Base {
  // @expect-error: Annotation cannot be applied to an overridden field.
  @AnnoFail010Mark
  field: int = 2
}

