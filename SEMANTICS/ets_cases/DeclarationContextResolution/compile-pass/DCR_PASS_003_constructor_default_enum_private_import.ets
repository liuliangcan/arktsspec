import { DcrCtorDefaultClass } from "../modules/dcr_class_defaults"

function main(): void {
  let c: DcrCtorDefaultClass = new DcrCtorDefaultClass()
  arktest.assertEQ(c.value, 1)
}

