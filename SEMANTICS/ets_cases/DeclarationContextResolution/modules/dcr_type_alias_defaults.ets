export class DcrAliasPublicA {
  value: int = 1
}

export class DcrAliasPublicB {
  value: int = 2
}

export type DcrPublicUnion = DcrAliasPublicA | DcrAliasPublicB

export function dcrAcceptPublicUnion(v: DcrPublicUnion): int {
  return 1
}

export function dcrMakePublicUnion(): DcrPublicUnion {
  return new DcrAliasPublicA()
}
