class FieldInheritRt004Trace {
  static value: string = ''

  static add(value: string): int {
    FieldInheritRt004Trace.value += value
    return 1
  }
}

class FieldInheritRt004Base {
  field: int = FieldInheritRt004Trace.add('B')
}

class FieldInheritRt004Derived extends FieldInheritRt004Base {
  override field: int = FieldInheritRt004Trace.add('D') + 1
}

let rt004Value: FieldInheritRt004Derived = new FieldInheritRt004Derived()
arktest.assertEQ(FieldInheritRt004Trace.value, 'BD')
arktest.assertEQ(rt004Value.field, 2)

