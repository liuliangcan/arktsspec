import { dcrFunctionEnumDefault as renamedDefault } from "../modules/dcr_function_defaults"

function main(): void {
  arktest.assertEQ(renamedDefault(), 1)
}

