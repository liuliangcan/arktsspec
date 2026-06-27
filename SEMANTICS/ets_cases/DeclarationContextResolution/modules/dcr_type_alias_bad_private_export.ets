class DcrAliasPrivateA {
  value: int = 1
}

class DcrAliasPrivateB {
  value: int = 2
}

// @expect-error: ESE1236581 Type 'DcrAliasPrivateA' used in export declaration(s) is not exported.
// @expect-error: ESE1236581 Type 'DcrAliasPrivateB' used in export declaration(s) is not exported.
export type DcrPrivateUnion = DcrAliasPrivateA | DcrAliasPrivateB

export function dcrUseBadPrivateUnion(v: DcrPrivateUnion): int {
  return 1
}
