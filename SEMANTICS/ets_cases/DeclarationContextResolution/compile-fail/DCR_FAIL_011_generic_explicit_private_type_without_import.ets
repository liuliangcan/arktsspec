import { DcrGenericBox } from "../modules/dcr_generic_defaults"

function main(): void {
  // @expect-error: ESE0371 Cannot find type 'DcrGenericPrivateInner'.
  // @expect-error: ESE0371 Cannot find type 'DcrGenericPrivateInner'.
  let box: DcrGenericBox<DcrGenericPrivateInner> = new DcrGenericBox<DcrGenericPrivateInner>()
  console.log(box.getValue())
}
