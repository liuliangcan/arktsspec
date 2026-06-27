import { DcrMethodOverrideDerived } from "../modules/dcr_class_defaults"

function main(): void {
  let v: DcrMethodOverrideDerived = new DcrMethodOverrideDerived()
  arktest.assertEQ(v.method(), 1)
}

