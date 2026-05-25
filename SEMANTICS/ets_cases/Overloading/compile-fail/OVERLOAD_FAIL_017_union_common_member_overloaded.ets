class OverloadFail017C {
  readInt(p: int): int {
    return p
  }

  readString(p: string): string {
    return p
  }

  overload read { readInt, readString }
}

class OverloadFail017D {
  read(p: int): int {
    return p
  }
}

function useUnion(v: OverloadFail017C | OverloadFail017D): int {
  // @expect-error: ESE0391 Overload declaration cannot be called by union.
  return v.read(1)
}
