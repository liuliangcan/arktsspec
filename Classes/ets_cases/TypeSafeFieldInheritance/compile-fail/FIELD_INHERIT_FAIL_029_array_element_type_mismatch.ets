class FieldInheritFail029Base {
  field: Object[] = ['base']
}

class FieldInheritFail029Derived extends FieldInheritFail029Base {
  // @expect-error: ESE52491 string[] is not the same field type as Object[].
  override field: string[] = ['derived']
}
