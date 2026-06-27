import * as defaults from "../modules/dcr_function_defaults"

function main(): void {
  arktest.assertEQ(defaults.dcrFunctionEnumDefault(), 1)
}

