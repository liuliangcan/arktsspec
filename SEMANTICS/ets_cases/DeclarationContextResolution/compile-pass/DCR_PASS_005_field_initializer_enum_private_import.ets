import { DcrFieldInitClass } from "../modules/dcr_class_defaults"

function main(): void {
  let c: DcrFieldInitClass = new DcrFieldInitClass()
  arktest.assertEQ(c.getValue(), 1)
  arktest.assertEQ(DcrFieldInitClass.getStaticValue(), 0)
}

