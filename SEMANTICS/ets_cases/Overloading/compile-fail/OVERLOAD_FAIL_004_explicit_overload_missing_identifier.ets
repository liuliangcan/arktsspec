function overloadFail004Value(p: int): int {
  return p
}

// @expect-error: ESE0143 Unresolved reference overloadFail004Missing
overload overloadFail004Call { overloadFail004Value, overloadFail004Missing }
