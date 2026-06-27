import { dcrFunctionConstDefault } from "../modules/dcr_function_defaults"

function main(): void {
  arktest.assertEQ(dcrFunctionConstDefault(), 9)
}

