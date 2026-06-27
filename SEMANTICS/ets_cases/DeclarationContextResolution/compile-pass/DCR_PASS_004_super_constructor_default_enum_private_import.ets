import { DcrCtorDefaultClass } from "../modules/dcr_class_defaults"

class DcrDerivedCtorDefaultClass extends DcrCtorDefaultClass {
  constructor() {
    super()
  }
}

function main(): void {
  let c: DcrDerivedCtorDefaultClass = new DcrDerivedCtorDefaultClass()
  arktest.assertEQ(c.value, 1)
}

