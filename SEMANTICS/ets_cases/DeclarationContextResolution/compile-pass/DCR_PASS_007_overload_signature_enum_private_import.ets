import { dcrPick } from "../modules/dcr_overload_defaults"

function main(): void {
  arktest.assertEQ(dcrPick(1), "int")
}

