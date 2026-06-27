import { dcrFunctionConstDefault } from "../modules/dcr_function_defaults"

function main(): void {
  // @expect-error: ESE0371 Cannot find type 'DcrExportedClassSymbol'.
  // @expect-error: ESE0371 Cannot find type 'DcrExportedClassSymbol'.
  let v: DcrExportedClassSymbol = new DcrExportedClassSymbol()
  dcrFunctionConstDefault(v.value)
}
