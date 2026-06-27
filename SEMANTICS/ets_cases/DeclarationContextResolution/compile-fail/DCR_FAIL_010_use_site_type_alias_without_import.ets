import { dcrMakePublicUnion } from "../modules/dcr_type_alias_defaults"

function main(): void {
  // @expect-error: ESE0371 Cannot find type 'DcrPublicUnion'.
  let v: DcrPublicUnion = dcrMakePublicUnion()
  console.log(v)
}
