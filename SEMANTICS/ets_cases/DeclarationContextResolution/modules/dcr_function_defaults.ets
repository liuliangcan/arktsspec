import { DcrEnum } from "./dcr_enum"
import { DCR_CONST_VALUE } from "./dcr_const"

export function dcrFunctionEnumDefault(v: DcrEnum = DcrEnum.one): int {
  return 1
}

export function dcrFunctionConstDefault(v: int = DCR_CONST_VALUE): int {
  return v
}

