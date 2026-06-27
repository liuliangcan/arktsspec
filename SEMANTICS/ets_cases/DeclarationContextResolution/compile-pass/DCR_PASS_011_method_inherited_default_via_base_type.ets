import { DcrMethodOverrideBase, DcrMethodOverrideDerived } from "../modules/dcr_class_defaults"

function main(): void {
  let v: DcrMethodOverrideBase = new DcrMethodOverrideDerived()
  arktest.assertEQ(v.method(), 1)
}

