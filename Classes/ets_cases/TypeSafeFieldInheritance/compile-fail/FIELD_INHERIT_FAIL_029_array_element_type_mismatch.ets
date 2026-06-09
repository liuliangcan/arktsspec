class FieldInheritFail029Base {
  field: Object[] = ['base']
}

class FieldInheritFail029Derived extends FieldInheritFail029Base {
  // @expect-error: ESE52491 field in FieldInheritFail029Derived cannot override field in FieldInheritFail029Base because overriding type is not compatible with the base type.
  override field: string[] = ['derived']
}
