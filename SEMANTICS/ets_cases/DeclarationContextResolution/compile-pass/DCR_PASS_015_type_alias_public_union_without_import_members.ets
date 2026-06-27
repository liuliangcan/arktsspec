import { dcrMakePublicUnion, dcrAcceptPublicUnion } from "../modules/dcr_type_alias_defaults"

function main(): void {
  arktest.assertEQ(dcrAcceptPublicUnion(dcrMakePublicUnion()), 1)
}

