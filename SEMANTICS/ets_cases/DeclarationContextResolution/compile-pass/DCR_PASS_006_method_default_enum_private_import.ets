import { DcrMethodDefaultClass } from "../modules/dcr_class_defaults"

function main(): void {
  let c: DcrMethodDefaultClass = new DcrMethodDefaultClass()
  arktest.assertEQ(c.method(), 1)
}

