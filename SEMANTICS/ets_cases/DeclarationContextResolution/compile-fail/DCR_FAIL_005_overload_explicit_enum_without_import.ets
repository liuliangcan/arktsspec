import { dcrPick } from "../modules/dcr_overload_defaults"

function main(): void {
  // @expect-error: ESE0127 No matching call signature for dcrPick(DcrEnum.one)
  // @expect-error: ESE0143 Unresolved reference DcrEnum
  dcrPick(DcrEnum.one)
}
