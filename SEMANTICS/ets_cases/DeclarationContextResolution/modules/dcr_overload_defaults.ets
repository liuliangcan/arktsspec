import { DcrEnum } from "./dcr_enum"

export function dcrPickEnum(v: DcrEnum): string {
  return "enum"
}

export function dcrPickInt(v: int): string {
  return "int"
}

export overload dcrPick {
  dcrPickEnum,
  dcrPickInt
}
