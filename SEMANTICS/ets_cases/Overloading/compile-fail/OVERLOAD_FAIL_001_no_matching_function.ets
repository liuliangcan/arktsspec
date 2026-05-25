function overloadFail001Value(p: int): int {
  return p
}

function overloadFail001Value(p: string): string {
  return p
}

// @expect-error: ESE0127 No matching call signature for overloadFail001Value(Boolean)
let overloadFail001Result: int = overloadFail001Value(true)
