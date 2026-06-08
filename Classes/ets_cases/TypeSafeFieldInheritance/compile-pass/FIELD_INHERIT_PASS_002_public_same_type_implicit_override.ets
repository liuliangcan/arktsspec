class FieldInheritPass002Base {
  field: string = 'base'
}

class FieldInheritPass002Derived extends FieldInheritPass002Base {
  field: string = 'derived'
}

export function runFieldInheritPass002(): string {
  let d: FieldInheritPass002Derived = new FieldInheritPass002Derived()
  return d.field
}

arktest.assertEQ(runFieldInheritPass002(), 'derived')

