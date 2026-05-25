class OverloadFail012Class {
  readInt(p: int): int {
    return p
  }

  // @expect-error: ESE0384 overloaded name must refer to an accessible method.
  overload read { readInt, readMissing }
}
