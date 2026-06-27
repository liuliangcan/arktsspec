import { dcrFunctionConstDefault } from "../modules/dcr_function_defaults"

function main(): void {
  // @expect-error: ESE0127 No matching call signature for dcrFunctionConstDefault(DCR_CONST_VALUE)
  // @expect-error: ESE0143 Unresolved reference DCR_CONST_VALUE
  dcrFunctionConstDefault(DCR_CONST_VALUE)
}
