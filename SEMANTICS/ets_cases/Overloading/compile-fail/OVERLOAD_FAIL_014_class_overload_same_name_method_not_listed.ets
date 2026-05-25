class OverloadFail014Class {
  read(p: int): int {
    return p
  }

  readString(p: string): string {
    return p
  }

  // @expect-error: ESE0397 Method with the same name as overload declaration 'read', overloadlist must list this medhod.
  overload read { readString }
}
