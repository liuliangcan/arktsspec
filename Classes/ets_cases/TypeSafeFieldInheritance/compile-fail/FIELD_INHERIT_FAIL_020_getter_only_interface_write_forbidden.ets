interface FieldInheritFail020Interface {
  get field(): int
}

class FieldInheritFail020Class implements FieldInheritFail020Interface {
  field: int = 20
}

let fail020Value: FieldInheritFail020Interface = new FieldInheritFail020Class()
// @expect-error: ESE0209 getter-only interface property has no setter.
fail020Value.field = 21
