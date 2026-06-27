import { DcrCtorDefaultClass } from "../modules/dcr_class_defaults"

function main(): void {
  // @expect-error: ESE0127 No matching construct signature for dcr_class_defaults.DcrCtorDefaultClass(DcrEnum.one)
  // @expect-error: ESE0143 Unresolved reference DcrEnum
  new DcrCtorDefaultClass(DcrEnum.one)
}
