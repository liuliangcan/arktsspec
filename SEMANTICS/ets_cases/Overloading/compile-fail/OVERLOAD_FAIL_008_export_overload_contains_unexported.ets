export function overloadFail008Exported(p: string): string {
  return p
}

function overloadFail008Hidden(p: int): int {
  return p
}

// @expect-error: ESE0456 The overload function must be exported along because the overload alias is exported.
export overload overloadFail008Call { overloadFail008Exported, overloadFail008Hidden }
