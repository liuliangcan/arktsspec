import { dcrFunctionEnumDefault } from "../modules/dcr_function_defaults"

function main(): void {
  arktest.assertEQ(dcrFunctionEnumDefault(), 1)
}

