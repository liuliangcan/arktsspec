class FieldInheritFail015Base {
  private field: int = 15
}

class FieldInheritFail015Derived extends FieldInheritFail015Base {
  readBaseField(): int {
    // @expect-error: ESE0293 private base field is not visible here.
    return this.field
  }
}
