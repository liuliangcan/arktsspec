import { dcrFunctionEnumDefault } from "../modules/dcr_function_defaults"

function main(): void {
  // @expect-error: ESE0127 No matching call signature for dcrFunctionEnumDefault(DcrEnum.one)
  // @expect-error: ESE0143 Unresolved reference DcrEnum
  dcrFunctionEnumDefault(DcrEnum.one)
}
