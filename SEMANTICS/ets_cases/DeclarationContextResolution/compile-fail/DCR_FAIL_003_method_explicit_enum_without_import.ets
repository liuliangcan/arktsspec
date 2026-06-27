import { DcrMethodDefaultClass } from "../modules/dcr_class_defaults"

function main(): void {
  let c: DcrMethodDefaultClass = new DcrMethodDefaultClass()
  // @expect-error: ESE0127 No matching call signature for method(DcrEnum.one)
  // @expect-error: ESE0143 Unresolved reference DcrEnum
  c.method(DcrEnum.one)
}
