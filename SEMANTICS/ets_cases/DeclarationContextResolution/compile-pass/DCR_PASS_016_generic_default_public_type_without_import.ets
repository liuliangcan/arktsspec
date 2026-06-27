import { DcrGenericBox, dcrGenericDefaultFunction } from "../modules/dcr_generic_defaults"

function main(): void {
  let box: DcrGenericBox = new DcrGenericBox()
  arktest.assertEQ(box.getValue(), 1)
  arktest.assertEQ(dcrGenericDefaultFunction(), 1)
}

