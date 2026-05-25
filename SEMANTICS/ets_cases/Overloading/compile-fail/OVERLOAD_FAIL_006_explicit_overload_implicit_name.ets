function overloadFail006Value(p: int): int {
  return p
}

function overloadFail006Value(p: string): string {
  return p
}

function overloadFail006Other(p: boolean): boolean {
  return p
}

// @expect-error: ESE0389 The overloaded name 'overloadFail006Value' can't refer to a function with overload signatures.
overload overloadFail006Call { overloadFail006Value, overloadFail006Other }
