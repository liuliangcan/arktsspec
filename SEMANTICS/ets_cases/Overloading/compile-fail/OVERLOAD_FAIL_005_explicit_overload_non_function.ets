function overloadFail005Value(p: int): int {
  return p
}

let overloadFail005Name: int = 1

// @expect-error: ESE0384 overloaded name must refer to an accessible method.
overload overloadFail005Call { overloadFail005Value, overloadFail005Name }
